# Install any info files:
for FILE in usr/info/*.info.gz ; do
  chroot . install-info /${FILE} /usr/info/dir 2> /dev/null
done

