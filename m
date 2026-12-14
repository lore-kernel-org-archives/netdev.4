Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262838;
	b=xOB/YtjSh4sC03s4uCgWyYVXYzCFw22F/lfgUkKdXV5lOg1dZFMvwN3t/+Ztnw8iTyT1
	 cF54QydtTQ8YupG9cHWp1/ZzJ+fPvXpvr+gK4EXxVhzCR3+HaVhTzTMmuNo1EoVqkBYkX
	 NyellpGGoyne7YGUasrBS9EIii7xJjP8F0udOZf63vfLEPrhrYVOcdRHQFbdo06MmgZTW
	 n/hNv3D92O7OiDSk7RUSgnGrBQcAk7QDqP6xpp+MTgopkkxEWTQmcLllsz2SxZeHN1lTZ
	 GAUuTSqDxiuqItKhoNXGLIoWbgzrt9rKqVrlclpkpz0B//wuJ8FAkcNkvzR7Z/givQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GBYKgrKQ1uJPN9LqQpBQ+Jh5Gb11FwqsIbtUJOYzeEI=;
	b=jQO0bzcIPKjopQoSJ9SGdy8692fepR/V7w/D8uD71aWCSIHzFGeunrc7FhBpxqfAewKv
	 c2oSnGXtBMRmKh838GdIR5z2D+jKVTYtPPEfnowTXSb6DOM6h2dCKr4d+l3jpxsG+nyBR
	 nhTpNx9RnLB+Dtm7iNd+mTWQlQC8ew92DeAgVQ809G4yJtDPBWBZsFzN/RuOYjc99sm7J
	 gU7jCmAoCLLJFN9iDnKRRuyyotPX721+E0plJV4zxL0iEQMq2jT3fGjtFq7UPqcgTpqSf
	 NyDPe4YNxXv9kEeQCxf9FaNlkjQBvxtsiQ3fx7FZk7XfgxuX6LheRb+DOigVDboH7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b="K/XAn5ZP";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3412D606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3412D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=K/XAn5ZP
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04bea9a93so31932585ad.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1797262837; x=1797867637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GBYKgrKQ1uJPN9LqQpBQ+Jh5Gb11FwqsIbtUJOYzeEI=;
        b=K/XAn5ZPSvv4jbkAiWSjHP5pyRDQ8dShyo0bVHfERKDVj7YEmMyJwOqWLXyvlxdsxW
         QcnaMHZi6DqHhobhxiGWb43clM4vsgIwIFiM9W1ns6m47N9uzWHfYQSphWhU5Mq4d6Jb
         grswzzntlfSiepaD0Xuv7CIs0s3ZvCuvcDxDaiwONDvkdnqfUS7y3Q4PqL+cor9bb+Zl
         lpZC4QtNJnWFwJN4yoOBxk58xgblmRQdGKK1oMzto+P+MgrZxk7sr0JqdbtUt9LQn2Af
         O2dZ4OUoYuUMDECuNEr6Fy5QxHKxQS4w2BKL7VPvEFGksVjDI/bOpMcSQEySJHCvypvW
         Wm0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262837; x=1797867637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBYKgrKQ1uJPN9LqQpBQ+Jh5Gb11FwqsIbtUJOYzeEI=;
        b=1Hfp8Q0L8UP2XOi3doajs8BIHSFq25yXmMwjgd0QWHgpfIQZXEOGjhFvrDCBmVEiSR
         XnNRXewSDfUTc3AtePyjeaITdvuoH9vzSdo7tHphfsUCVRNJexfoByc+f4RVunBQZD3r
         e0Nde5Kce85hyXvzB2JUA1XaCJg6aJdHVAZRdmpKRGrjys8tWX6ntRiebRlhkLvVHix0
         Gl/l0IodIxDJij26wB4NPx+Jd3acubaMTUkfWaLCdCLAi2oEIq8GH4O+CRE7pusGmQny
         X93o9G2Cz35AbqqO2L3i+ufeIFB+BK0wGHCLdpdKzUAy4AnLgHjN81ZySCZeO4h+LBsA
         wrHg==
X-Gm-Message-State: AB4q+uH+5tI0DkAIlUjsz2ntBEchFuq8nYtBFDdAhTOMQV34OGjYYfDW
	HFoWqcboAzPqGD4rp2VG/eXtX7DZ4DO+UIUvuj07Z5g8dCOo974f/fQ7fqNpsB/Jkr/UIxPCsqs
	9GOYUXdoQ
X-Gm-Gg: AZFdTZc+DRIkItZur8l09ZbiDKsLWquIP70Pz+76aLCPtJQJoG2+s1aEXvVsFauy/ZM
	ysTmQ/3i26DuuF15KFlds05O4E/Ca3vY2kGNja4TavYqiV7+PzXkTxm1zaT0mpERWroGfWq8NzI
	Xqn8B+S0iNvQis4ejyeZKeOokPCPN+52hP7ePb148WuYjc4Z+jXMqqDgVblCTNSkB8Kv3KlDTNY
	CWRfWFj7K/DH4sz043VNGTXB7QzPle3R74tLmGoo7tiIHdVWdDjehoKw2S3rKGIYWf/NHfkkIOY
	uYWxgIN4KNaqswTK2csGXmsmdHJ8SFaFa1SFNi7OrJuEJC6gRuzxqmFhHpsD7MakGCQiM8fKu5j
	1/PaNC7ZwCH90/TY7TG/eQp/3viDKBR1/iMoaxPlQ+o9X51+rGeBn50zBjf8ABB63hooR758mwp
	ILeI5CPip2DT8ZkMG+HE0XbSrx1ORW7PkHiArTu+EVBoZWjzOf3ndwdzh3ZPbypQi0VmP2pahTU
	AlycoGsOeXBGgY5weWznqeCDXqY/7V3kbBjGHSth9B9psYb9gMAtJKD40OJjAjG4reE+WzRxCAj
	Vr3pyRdBZ/6NjAzZMZQmbD+Tg+Bz6E+xWszNrACnI3fQzfjM2rEm0kfwVwTrYXUu3KZJ3UnJ3ey
	JllPrKd16b+6j2j6ZvAvh
X-Received: by 2002:a17:903:124c:b0:2ed:3c61:bb83 with SMTP id d9443c01a7336-2f4a93e8723mr62817105ad.16.1797262837055;
        Mon, 14 Dec 2026 07:40:37 -0800 (PST)
Received: from 24c857d0c3be.. ([122.51.212.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d614ebsm49280425ad.5.2026.12.14.07.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:40:36 -0800 (PST)
From: Zihan Xi <zihanx@nebusec.ai>
To: netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	kuniyu@google.com,
	rjethwani@purestorage.com,
	brauner@kernel.org,
	runyu.xiao@seu.edu.cn,
	leitao@debian.org,
	jiayuan.chen@shopee.com,
	zirajs7@gmail.com,
	tom@herbertland.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	vega@nebusec.ai,
	zihanx@nebusec.ai
Subject: [PATCH net-next v3 0/2] kcm: bound message memory by send buffer
Date: Mon, 14 Dec 2026 15:40:07 +0000
Message-ID: <cover.1796951967.git.zihanx@nebusec.ai>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

KCM message construction can retain page backing and skb metadata beyond
what the current socket write-memory accounting charges. A non-root
AF_KCM sender can trigger the issue without a TCP attachment or BPF
program. This series accounts retained message memory against the
per-socket send budget and documents the resulting transmit limit.

An LLM was used to help create this patch.

This bug is tracked at: https://bugtracker.nebusec.ai/f/12034 (12034)

Changes in v3:
- Charge the backing folio once per message, rather than once per page
  fragment from the same folio. Charge page-frag backing once per message.
- Use exact skb truesize for admission and bound waits by the space needed.
- Retry allocation after a bounded memory-pressure backoff, and recheck
  the live SO_SNDBUF budget after a wait.
- Document the per-message budget and the effect of a later SO_SNDBUF
  reduction.

Link to v2: https://lore.kernel.org/all/cover.1796043121.git.zihanx@nebusec.ai/

Bug details:

kcm_sendmsg() retains page fragments and skb metadata while building a
KCM message. Charging only payload bytes lets fragmented messages retain
more memory than their socket write-memory charge accounts for. The patch
tracks page backing and skb truesize in the message, charging and
uncharging it symmetrically as the message is built, sent, or discarded.
The budget is per message against the KCM socket's SO_SNDBUF; shared page
backing used by different messages can be charged once to each message.

Reproducer:

Build and boot the patched kernel with AF_KCM enabled in a 2-vCPU, 2-GB
x86 QEMU guest. From a root guest shell, run the reproducer as UID 1001:

    su -s /bin/sh test_user
    id -u
    gcc -O2 -Wall -Wextra -o kcm-mini-poc kcm-mini-poc.c
    ./kcm-mini-poc

`id -u` prints 1001. On the unpatched baseline, a 64-MiB SOCK_DGRAM send
with requested SO_SNDBUF=4096 (effective 8192) returned 64 MiB; the
following one-byte send returned EAGAIN. On v3, the 64-MiB send and the
following one-byte send both returned EMSGSIZE. A one-byte send with
requested SO_SNDBUF=32768 (effective 65536) returned 1.

v3 reproducer output:

    requested_sndbuf=4096 actual_sndbuf=8192 payload=67108864 first_send=-1 (Message too long)
    second_send=-1 (Message too long)

------BEGIN kcm-mini-poc.c------
#define _GNU_SOURCE
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <unistd.h>

#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif

int main(void)
{
	const size_t size = 64 * 1024 * 1024;
	int sndbuf = 4096, actual, fd;
	char byte = 'x';
	char *buf;
	ssize_t sent;

	fd = socket(AF_KCM, SOCK_DGRAM, KCMPROTO_CONNECTED);
	if (fd < 0) {
		perror("socket(AF_KCM)");
		return 1;
	}
	if (setsockopt(fd, SOL_SOCKET, SO_SNDBUF, &sndbuf, sizeof(sndbuf))) {
		perror("setsockopt(SO_SNDBUF)");
		return 1;
	}
	if (getsockopt(fd, SOL_SOCKET, SO_SNDBUF, &actual,
		       &(socklen_t){ sizeof(actual) })) {
		perror("getsockopt(SO_SNDBUF)");
		return 1;
	}
	buf = mmap(NULL, size, PROT_READ | PROT_WRITE,
		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	if (buf == MAP_FAILED) {
		perror("mmap");
		return 1;
	}
	memset(buf, 'x', size);
	sent = send(fd, buf, size, MSG_DONTWAIT);
	printf("requested_sndbuf=%d actual_sndbuf=%d payload=%zu first_send=%zd",
	       sndbuf, actual, size, sent);
	if (sent < 0)
		printf(" (%s)", strerror(errno));
	putchar('\n');

	errno = 0;
	sent = send(fd, &byte, sizeof(byte), MSG_DONTWAIT);
	printf("second_send=%zd", sent);
	if (sent < 0)
		printf(" (%s)", strerror(errno));
	putchar('\n');
	close(fd);
	munmap(buf, size);
	return 0;
}
------END kcm-mini-poc.c------

Additional runtime tests used the same KASAN-enabled 2-vCPU, 2-GB QEMU
guest. The AF_KCM sender ran as UID 1001. Results:

- SO_SNDBUF checks: requested 4096/effective 8192 rejected a 64-MiB
  send with EMSGSIZE; requested 32768/effective 65536 accepted a
  one-byte send.
- With net.core.max_skb_frags=1, a 126-point splice sweep over requested
  SO_SNDBUF values 2200..3200 passed the coalescing boundary: at 2528,
  the first one-byte splice succeeded and the second returned EMSGSIZE;
  at 2536, both succeeded.
- A 64-KiB splice from a 2-MiB hugetlb folio succeeded with requested
  SO_SNDBUF=2 MiB (effective 4 MiB) and net.core.wmem_max=4 MiB.
- fail_page_alloc forced a page-allocation failure in the UID-1001
  sender's page-frag refill path (min-order=0). With SO_SNDTIMEO=2 seconds,
  it remained blocked after 500 ms, then returned EAGAIN after 2026 ms;
  sk_sndbuf was moderated to 66496.
- A second fail_page_alloc run reduced sk_sndbuf to 16864; the next
  65536-byte send and subsequent one-byte append returned EMSGSIZE, and
  zero-length MSG_EOR returned 0.

The fail_page_alloc probes were run from a root guest shell. They set
probability=100, interval=1, times=100, min-order=0,
ignore-gfp-wait=N, task-filter=Y, then write 1 to
/proc/<sender-pid>/make-it-fail. The sender drops to UID 1001 before
creating the AF_KCM socket. Compile and run the probes from the guest:

    gcc -O2 -Wall -Wextra -o pressure-wait-kcm pressure-wait-kcm.c
    gcc -O2 -Wall -Wextra -o pressure-shrink-kcm pressure-shrink-kcm.c
    ./pressure-wait-kcm
    ./pressure-shrink-kcm

For the coalescing sweep, set net.core.max_skb_frags=1 as root and run
as test_user:

    sysctl -w net.core.max_skb_frags=1
    gcc -O2 -Wall -Wextra -o coalesce-boundary coalesce-boundary-poc-unprivileged.c
    su -s /bin/sh test_user -c ./coalesce-boundary

For the large-folio splice test, reserve two huge pages and raise the
send-buffer maximum as root, then run the probe as test_user:

    sysctl -w vm.nr_hugepages=2
    sysctl -w net.core.wmem_max=4194304
    gcc -O2 -Wall -Wextra -o large-folio-splice kcm-large-folio-splice.c
    su -s /bin/sh test_user -c ./large-folio-splice

The probe sources follow.

------BEGIN pressure-wait-kcm.c------
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/kcm.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>
#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif
struct shared {
 atomic_int ready, go, done;
 long queued, partial, blocked, append, eor;
 int err_queued, err_partial, err_blocked, err_append, err_eor;
 int sndbuf_before, sndbuf_after;
 long elapsed_ms;
};
static int write_file(const char *path, const char *value)
{
 int fd = open(path, O_WRONLY); size_t n = strlen(value); int ret;
 if (fd < 0) return -1;
 ret = write(fd, value, n) == (ssize_t)n ? 0 : -1;
 close(fd); return ret;
}
static long read_num(const char *path)
{
 char b[64] = {}; int fd = open(path, O_RDONLY); ssize_t n;
 if (fd < 0) return -1;
 n = read(fd, b, sizeof(b) - 1); close(fd);
 return n < 0 ? -1 : strtol(b, NULL, 10);
}
static int sndbuf(int fd)
{
 int n = 0; socklen_t l = sizeof(n);
 return getsockopt(fd, SOL_SOCKET, SO_SNDBUF, &n, &l) ? -1 : n;
}
static void child(struct shared *s)
{
 struct timeval tv = { .tv_sec = 2 };
 struct timespec a, b;
 char *buf = calloc(1, 180000);
 int fd;
 if (setuid(1001) || !buf) _exit(10);
 fd = socket(AF_KCM, SOCK_SEQPACKET, KCMPROTO_CONNECTED);
 if (fd < 0 || setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof(tv))) _exit(11);
 s->sndbuf_before = sndbuf(fd);
 errno = 0; s->queued = send(fd, buf, 98304, MSG_EOR | MSG_BATCH); s->err_queued = errno;
 if (s->queued != 98304) _exit(12);
 errno = 0; s->partial = send(fd, buf + 98304, 32768, MSG_DONTWAIT); s->err_partial = errno;
 if (s->partial != 32768) _exit(13);
 atomic_store_explicit(&s->ready, 1, memory_order_release);
 while (!atomic_load_explicit(&s->go, memory_order_acquire)) usleep(1000);
 clock_gettime(CLOCK_MONOTONIC, &a);
 errno = 0; s->blocked = send(fd, buf + 131072, 32768, 0); s->err_blocked = errno;
 clock_gettime(CLOCK_MONOTONIC, &b);
 s->elapsed_ms = (b.tv_sec - a.tv_sec) * 1000 + (b.tv_nsec - a.tv_nsec) / 1000000;
 s->sndbuf_after = sndbuf(fd);
 errno = 0; s->append = send(fd, buf + 170000, 1, MSG_DONTWAIT); s->err_append = errno;
 errno = 0; s->eor = send(fd, NULL, 0, MSG_DONTWAIT | MSG_EOR); s->err_eor = errno;
 atomic_store_explicit(&s->done, 1, memory_order_release);
 close(fd); free(buf); _exit(0);
}
int main(void)
{
 struct shared *s = mmap(NULL, sizeof(*s), PROT_READ|PROT_WRITE, MAP_SHARED|MAP_ANONYMOUS, -1, 0);
 pid_t pid; char path[80]; int status;
 if (s == MAP_FAILED) return 2;
 memset(s, 0, sizeof(*s)); pid = fork(); if (pid < 0) return 3; if (!pid) child(s);
 for (int i=0; i<5000 && !atomic_load(&s->ready); i++) usleep(1000);
 if (!atomic_load(&s->ready)) { kill(pid,SIGKILL); return 4; }
 snprintf(path, sizeof(path), "/proc/%d/make-it-fail", pid);
 if (write_file("/sys/kernel/debug/fail_page_alloc/probability", "100") ||
     write_file("/sys/kernel/debug/fail_page_alloc/interval", "1") ||
     write_file("/sys/kernel/debug/fail_page_alloc/times", "100") ||
     write_file("/sys/kernel/debug/fail_page_alloc/min-order", "0") ||
     write_file("/sys/kernel/debug/fail_page_alloc/ignore-gfp-wait", "N") ||
     write_file("/sys/kernel/debug/fail_page_alloc/task-filter", "Y") || write_file(path, "1")) {
  perror("configure fail_page_alloc"); kill(pid,SIGKILL); waitpid(pid,NULL,0); return 5;
 }
 atomic_store_explicit(&s->go, 1, memory_order_release);
 usleep(500000);
 printf("sender_still_waiting_after_500ms=%d\n", !atomic_load(&s->done));
 for (int i=0; i<5000 && !atomic_load(&s->done); i++) usleep(1000);
 write_file("/sys/kernel/debug/fail_page_alloc/task-filter", "N");
 write_file("/sys/kernel/debug/fail_page_alloc/probability", "0");
 waitpid(pid, &status, 0);
 printf("uid=1001 sndbuf_before=%d queued_batch=%ld partial_before_pressure=%ld\n",s->sndbuf_before,s->queued,s->partial);
 printf("pressure_send=%ld errno=%d (%s) elapsed_ms=%ld sndbuf_after=%d\n",s->blocked,s->err_blocked,strerror(s->err_blocked),s->elapsed_ms,s->sndbuf_after);
 printf("append_after_pressure=%ld errno=%d (%s) zero_eor_after_pressure=%ld errno=%d (%s)\n",s->append,s->err_append,strerror(s->err_append),s->eor,s->err_eor,strerror(s->err_eor));
 printf("child_status=%d fail_times_remaining=%ld\n",WIFEXITED(status)?WEXITSTATUS(status):-1,read_num("/sys/kernel/debug/fail_page_alloc/times"));
 return 0;
}
------END pressure-wait-kcm.c------

------BEGIN pressure-shrink-kcm.c------
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/kcm.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/wait.h>
#include <sys/types.h>
#include <unistd.h>
#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif
struct shared { atomic_int ready, go, done; long first, second, append, eor; int err_first, err_second, err_append, sndbuf0, sndbuf1, sndbuf2; };
static int write_file(const char *path, const char *value) { int fd=open(path,O_WRONLY); size_t n=strlen(value); if(fd<0)return -1; int r=write(fd,value,n)==(ssize_t)n?0:-1; close(fd); return r; }
static long read_num(const char *path) { char b[64]={0}; int fd=open(path,O_RDONLY); if(fd<0)return -1; ssize_t n=read(fd,b,sizeof(b)-1); close(fd); return n<0?-1:strtol(b,NULL,10); }
static void report(const char *s, long v, int e) { printf("%s=%ld errno=%d (%s)\n",s,v,e,strerror(e)); }
static int getsnd(int fd) { int n=0; socklen_t l=sizeof(n); return getsockopt(fd,SOL_SOCKET,SO_SNDBUF,&n,&l)?-1:n; }
static void child(struct shared *s) {
 if(setuid(1001)) _exit(9);
 int fd; char *buf=malloc(131072); if(!buf) _exit(10); memset(buf,0x5a,131072);
 fd=socket(AF_KCM,SOCK_SEQPACKET,KCMPROTO_CONNECTED); if(fd<0) _exit(11);
 if(fcntl(fd,F_SETFL,O_NONBLOCK)) _exit(12);
 s->sndbuf0=getsnd(fd);
 errno=0; s->first=send(fd,buf,32768,MSG_DONTWAIT); s->err_first=errno;
 atomic_store_explicit(&s->ready,1,memory_order_release);
 while(!atomic_load_explicit(&s->go,memory_order_acquire)) usleep(1000);
 errno=0; s->second=send(fd,buf+32768,65536,MSG_DONTWAIT); s->err_second=errno;
 s->sndbuf1=getsnd(fd);
 errno=0; s->append=send(fd,buf+98304,1,MSG_DONTWAIT); s->err_append=errno; s->sndbuf2=getsnd(fd);
 errno=0; s->eor=send(fd,NULL,0,MSG_DONTWAIT|MSG_EOR); report("zero_eor_after_pressure",s->eor,errno);
 atomic_store_explicit(&s->done,1,memory_order_release); close(fd); free(buf); _exit(0);
}
int main(void) {
 struct shared *s=mmap(NULL,sizeof(*s),PROT_READ|PROT_WRITE,MAP_SHARED|MAP_ANONYMOUS,-1,0); pid_t pid; int st; char path[96];
 if (s == MAP_FAILED) return 2;
 memset(s, 0, sizeof(*s));
 pid = fork();
 if (pid < 0) return 3;
 if (!pid) child(s);
 for(int i=0;i<5000&&!atomic_load(&s->ready);i++)usleep(1000);
 if(!atomic_load(&s->ready)){kill(pid,SIGKILL);return 4;}
 snprintf(path,sizeof(path),"/proc/%d/make-it-fail",pid);
 printf("child_pid=%d sndbuf_before=%d first=%ld errno=%d (%s)\n",pid,s->sndbuf0,s->first,s->err_first,strerror(s->err_first));
 if(s->first!=32768){kill(pid,SIGKILL);return 5;}
 if(write_file("/sys/kernel/debug/fail_page_alloc/probability","100")||write_file("/sys/kernel/debug/fail_page_alloc/interval","1")||write_file("/sys/kernel/debug/fail_page_alloc/times","100")||write_file("/sys/kernel/debug/fail_page_alloc/min-order","0")||write_file("/sys/kernel/debug/fail_page_alloc/ignore-gfp-wait","N")||write_file("/sys/kernel/debug/fail_page_alloc/task-filter","Y")||write_file(path,"1")){perror("configure fail_page_alloc");kill(pid,SIGKILL);waitpid(pid,NULL,0);return 6;}
 atomic_store_explicit(&s->go,1,memory_order_release);
 for(int i=0;i<5000&&!atomic_load(&s->done);i++)usleep(1000);
 write_file(path,"0"); write_file("/sys/kernel/debug/fail_page_alloc/probability","0"); write_file("/sys/kernel/debug/fail_page_alloc/task-filter","N");
 printf("send_after_forced_refill_failure=%ld errno=%d (%s) sndbuf_after=%d\n",s->second,s->err_second,strerror(s->err_second),s->sndbuf1);
 printf("append_after_shrink=%ld errno=%d (%s) zero_eor=%ld sndbuf_after_append=%d\n",s->append,s->err_append,strerror(s->err_append),s->eor,s->sndbuf2);
 waitpid(pid,&st,0); printf("child_status=%d fail_times_remaining=%ld\n",WIFEXITED(st)?WEXITSTATUS(st):-1,read_num("/sys/kernel/debug/fail_page_alloc/times")); return 0;
}
------END pressure-shrink-kcm.c------

The coalescing and large-folio splice probe sources follow.

------BEGIN coalesce-boundary-poc-unprivileged.c------
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/kcm.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/uio.h>
#include <unistd.h>

#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif

static void try_budget(char *page, int sndbuf)
{
	struct iovec iov = { .iov_base = page, .iov_len = 2 };
	int p[2] = { -1, -1 }, fd = -1;
	ssize_t vm, first = -1, second = -1;
	int first_errno = 0, second_errno = 0;

	if (pipe(p))
		goto out;
	vm = vmsplice(p[1], &iov, 1, 0);
	if (vm != 2)
		goto out;
	fd = socket(AF_KCM, SOCK_DGRAM, KCMPROTO_CONNECTED);
	if (fd < 0 || setsockopt(fd, SOL_SOCKET, SO_SNDBUF,
				 &sndbuf, sizeof(sndbuf)))
		goto out;

	errno = 0;
	first = splice(p[0], NULL, fd, NULL, 1, SPLICE_F_MORE);
	first_errno = errno;
	if (first == 1) {
		errno = 0;
		second = splice(p[0], NULL, fd, NULL, 1, 0);
		second_errno = errno;
	}
	printf("sndbuf_request=%d first=%zd first_errno=%d second=%zd second_errno=%d\n",
	       sndbuf, first, first_errno, second, second_errno);
out:
	if (fd >= 0)
		close(fd);
	if (p[0] >= 0)
		close(p[0]);
	if (p[1] >= 0)
		close(p[1]);
}

int main(void)
{
	char *page = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	int sndbuf;

	if (page == MAP_FAILED) {
		perror("mmap");
		return 1;
	}
	memset(page, 0x5a, 4096);
	for (sndbuf = 2200; sndbuf <= 3200; sndbuf += 8)
		try_budget(page, sndbuf);
	munmap(page, 4096);
	return 0;
}
------END coalesce-boundary-poc-unprivileged.c------

------BEGIN kcm-large-folio-splice.c------
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/uio.h>
#include <unistd.h>

#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif

int main(void)
{
	const size_t folio_size = 2 * 1024 * 1024;
	const size_t len = 64 * 1024;
	int pipefd[2], fd, sndbuf = 2 * 1024 * 1024, actual;
	char *folio;
	ssize_t n, sent;
	socklen_t olen = sizeof(actual);

	folio = mmap(NULL, folio_size, PROT_READ | PROT_WRITE,
		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
	if (folio == MAP_FAILED) {
		perror("mmap(MAP_HUGETLB)");
		return 1;
	}
	memset(folio, 'x', len);
	if (pipe(pipefd)) {
		perror("pipe");
		return 1;
	}
	{
		struct iovec iov = { .iov_base = folio, .iov_len = len };
		n = vmsplice(pipefd[1], &iov, 1, 0);
	}
	if (n != (ssize_t)len) {
		fprintf(stderr, "vmsplice=%zd errno=%d (%s)\n", n, errno,
			strerror(errno));
		return 1;
	}
	fd = socket(AF_KCM, SOCK_DGRAM, KCMPROTO_CONNECTED);
	if (fd < 0) {
		perror("socket(AF_KCM)");
		return 1;
	}
	if (setsockopt(fd, SOL_SOCKET, SO_SNDBUF, &sndbuf, sizeof(sndbuf))) {
		perror("setsockopt(SO_SNDBUF)");
		return 1;
	}
	if (getsockopt(fd, SOL_SOCKET, SO_SNDBUF, &actual, &olen)) {
		perror("getsockopt(SO_SNDBUF)");
		return 1;
	}
	sent = splice(pipefd[0], NULL, fd, NULL, len, 0);
	printf("uid=%d folio_size=%zu payload=%zu requested_sndbuf=%d actual_sndbuf=%d splice=%zd",
	       getuid(), folio_size, len, sndbuf, actual, sent);
	if (sent < 0)
		printf(" errno=%d (%s)", errno, strerror(errno));
	putchar('\n');
	close(fd);
	close(pipefd[0]);
	close(pipefd[1]);
	munmap(folio, folio_size);
	return 0;
}
------END kcm-large-folio-splice.c------

The tested image reported 7.4.0-rc5-gaa2fb7397b6e; its KCM source
matches this series, and CONFIG_KASAN=y was enabled. The post-test dmesg
scan found no KASAN report, BUG, Oops, or kernel panic; it showed the
expected fail_page_alloc traces from the two targeted sender processes.

Best regards,
Zihan Xi

Zihan Xi (2):
  net: kcm: account retained message memory
  net: kcm: document transmit memory budget

 Documentation/networking/kcm.rst |  15 +
 include/net/kcm.h                |   3 +
 net/kcm/kcmsock.c                | 586 ++++++++++++++++++++++++++++---
 3 files changed, 546 insertions(+), 58 deletions(-)


base-commit: 9bdf19a2c2479b79c9d11a5390d793f57287cd12
-- 
2.43.0

