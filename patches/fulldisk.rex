-- fulldisk.rex DIR: DIR is on a small file system with 60,000 bytes and more
-- free.  The parts say what they see; a part can hang on an unpatched trunk.
parse arg part dir
f = dir'data'part; ballast = dir'ballast'
call SysFileDelete f; call SysFileDelete ballast
call on notready name nr
failed = 0
parse value SysDriveInfo(dir~left(2)) with . free .
keep = (part = 'close' | part = 'reopen')~?(0, 40000)     -- bytes we leave for the data
call charout ballast, copies('b', free - keep); call charout ballast
failed = 0
select case part
  when 'close' then do                  -- all in the buffer, only the close can fail
    left = lineout(f, copies('x', 3000)); nop
    say part 'lineout' left 'failed' failed
    failed = 0
    closed = stream(f, 'c', 'close')
    say part 'close' closed 'failed' failed
  end
  when 'reopen' then do                 -- use the stream again after a close that failed
    s = .stream~new(f); s~open('write replace'); s~lineout(copies('x', 3000))
    say part 'close' s~close
    call SysFileDelete ballast
    say part 'open' s~open('write replace') 'lineout' s~lineout('abc') 'close' s~close
    say part 'open' s~open('read') 'linein' s~linein 'close' s~close
  end
  when 'execio' then do
    address hostemu
    line.0 = 1; line.1 = copies('x', 100000)
    'execio * diskw "'f'" (finis stem line.'
    say part 'rc' rc
  end
  otherwise                             -- retry, append: free space, write again
    if part = 'append' then call stream f, 'c', 'open write append'
    retries = 0
    do i = 1 to 1200
      do until \again
        again = 0; left = lineout(f, right(i, 49, '0')); nop
        if failed then do
          failed = 0; retries += 1
          say part 'failed at line' i 'result' left
          if retries > 3 then exit 9
          call SysFileDelete ballast; again = (left \= 0)
        end
      end
    end
    closed = stream(f, 'c', 'close')
    a = .file~readLines(f); wrong = 0
    do i = 1 to a~items; if a[i] \== right(i, 49, '0') then wrong += 1; end
    say part 'close' closed 'lines' a~items 'of 1200, wrong' wrong
end
call SysFileDelete ballast; call SysFileDelete f
exit
nr: failed = 1; return
::requires 'hostemu' LIBRARY
