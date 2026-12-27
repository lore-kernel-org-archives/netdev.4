Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371548;
	b=F2Q0rGzsYbahBn5TQ75HdxbRuWbTDQZlSf0teOwH3pO5r+fUufuSvvvZMhe+9UhN8BkE
	 OsyuisoDdE/lwWB8eMHfhX5AWXZMkTMwsMi7NMVB9sPmvAWN3x182Sq+addar+KNW0HiY
	 HcgdflGZ4IE/StwZGbAZptgoCcD5CDpaIqOWEFum9l3ywYzg4mDPpw1Q1yGESLm/EWZDP
	 x4w3FUiGsvibX4/Rfxc3hMGIy3vyjZtlQJ/4G5Oa3l+HzbTeiw9DkSoTTcbNesxfI5Ohc
	 FK5SJrS6YZ0qHamOwa8a0qHnWMzK7lE996thVLPBBXsWAKk8dZmEjxu46xd7lXnt2+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yl4A7XQlvtK+DoVFE95NukmSLNVKo05FvzEkl0ELML0=;
	b=SXIk0GJnHkYCYLMh8ei36aZK2jjH/xhMw3kMzdD2TF+sfjfrBfWjpOyifY7MKlU7L1vO
	 MubR4XWNmDScheiA9lLW6GFQ6Bd1QDc8VhMupElNmo/Mbi4jKkIBfjf3fQ6Omt474u0Zf
	 gm54JfmvwR+o4fKi0AG5Vfq98Wy7zWcpz0SRniWUjXxJpU5Mi2H4EVQrq5UIyrCs305FS
	 EvTRv4Lhm6Y/kGOblSZ5Vgfu81aA1ywHJIUZZy4PgiSS+PJZmm5P/pIj3BDqxzMCk4DKb
	 Pz2N8IVDp8z2uBZVl9IjOVKF120pll+wsyyA0x5JJwyYKva0nawL7rer/krPMJNpanw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S7XK7u/l";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9235D606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 11:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9235D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7XK7u/l
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f24b5503e2so242624b3a.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798371547; x=1798976347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yl4A7XQlvtK+DoVFE95NukmSLNVKo05FvzEkl0ELML0=;
        b=S7XK7u/lr6sV09+ES17pjQ0tRolW1YxmoDwEdpgVJF5TRAyL+UhZ+RoCuPz81FiLfG
         xuWxuIFKzHkC4Sp3+edG8QXYa1SbI5q1Qn6h4iW5sPWgaLArBKNDmNgTFYffosMkx1za
         c+bdbrSfHwVwmJsZ+fUSCdtbksEbOrTlF+gUppaPGcQnWtQOnR7gn9SFRgtRX4uTcLQV
         SNx80mmRRcQ8tDQS2kF4EKbdAoTKwt4FGrTsS5moIYUq7YNGJDuX2gPVYLxpNxsXtfgz
         x8W5SoiVNd+3NdFmjVpQeZJkdsVXHaj/RDjrishQtYyjulfouNTu99AFr043RmqNiBgS
         Is1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798371547; x=1798976347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yl4A7XQlvtK+DoVFE95NukmSLNVKo05FvzEkl0ELML0=;
        b=DwDDg5HGNHkz/Q3/k+l+R0jQ2AckkOWgJu8ArdfN899HI2tlj+/GecoY/v8BedDmQH
         0ylhmXA9ea5Zb4QBSGrNTtIHRCnGrL9jullPMgdQV8lNRPq494ggOvefs8YAliOuRbWe
         66V/Fzrw+X//9bqJbF0ycEp+mmqQDFuGKAi2DSJ+bNv3G76mFhZeGM9yNbu+Ro9ZY323
         6rkLEjUfs7NT7hDa4txlE0v0Hw+rFOmR/xKcCoQHbO+UeoxE8ZgJ0g+Blj5RmL3Mce9y
         sT6D8OwVrApJbCT8oqhYdL7gS3XN7MrLlF7iUQHHfkaBbBUoDVGcBRlf2EqSj8CBzOI0
         WawQ==
X-Gm-Message-State: AB4q+uEMkcuYsEkFePosFD/Y05NSpDIFsWrFrsdDt5+fc2Zyzcf5F9nn
	tFw/zYNRbTtYZtXFONslXjy7QHTLzLHN9Vcy6Ln0Nn+Ncyei0yYNVV+KReRRgFPVieA=
X-Gm-Gg: AZFdTZc7r+H6Aff0mci97A/UKAoOKs9VsZL7TDFtysZsJfdXacexk8oqTDC99N4fM2K
	ASCp4/NA8Z8pRg3RbXIkNsOnim5VHe3Huf6WaIGeLQ4BZKwGdvtHlskf1AJn7CxVCgvoZHsOID2
	uLQ/IR4aQ4AEGHUjHVZlcBs6shnHCz1b2e/FKmKeBXhZ9n6nJsNXWSR8KmCy6V/SgAm8Tgoc9Jj
	3+4PHh+9FWk65y6utQheoheYGiAcExx8L43/x3AZzdk5bkFly0tEeWHtFRlOcv/yqmsXYMWm6Gx
	2zaAqpOdjDSftMhTVKwK7Cm6DU02WK1vAvDmEWco+H3pTsFgtCUSvLoCqXk4DX/nOOHfZcxMviT
	KAzj+5Ldu0yWGNFtDf3E2KdhtDPB4slvfMs9NmWsAVf0+8lDmP0RPabWd4YW9h8Vb6E4g3dzi0T
	XQdh+BtWMnrTow2hcd2q+VHHpMAa+0WymtyqQhpxNdJzTQbIjTSgRuaiWMhvb1pdV0kVRX9f0NH
	GLrHDKGHOS28FLZ+LVgalS1fyK6NXm3xIBhN31jbct3ruIkLCmPrkdqBq61n3hn5o7hhZKyU7tg
	vUdYk3RWZSiG85yjfatuUS18oBmahWFWwzG+X2uqsNwEN3IXePVxpPjoDCGOXNDY/ii/YVs=
X-Received: by 2002:a05:6a00:3385:b0:8a0:4f14:8a4d with SMTP id d2e1a72fcca58-8f274db3dbfmr21369449b3a.2.1798371546923;
        Sun, 27 Dec 2026 03:39:06 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm18100052b3a.4.2026.12.27.03.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:39:06 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Eduard Zingerman <eddyz87@gmail.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Song Liu <song@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [BUG] bpf: bpf_bind() from an IPv4 cgroup connect hook oopses in __inet6_bind() on the NULL ipv6_pinfo
Date: Sun, 27 Dec 2026 11:38:58 +0000
Message-ID: <20261227193857.311091553-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

connect() on an AF_INET socket panics the kernel when a cgroup sock-addr
program attached for BPF_CGROUP_INET4_CONNECT calls bpf_bind() with an
AF_INET6 address.

bpf_bind() (net/core/filter.c) picks the bind implementation purely from
the address family in its program-controlled buffer:
addr->sa_family == AF_INET6 dispatches straight to __inet6_bind(), with
no check that sk itself is an IPv6 socket. sock_addr_func_proto() grants
the helper to both BPF_CGROUP_INET4_CONNECT and BPF_CGROUP_INET6_CONNECT
programs, so an IPv4 socket gets there easily.

__inet6_bind() does np = inet6_sk(sk), which is inet_sk(sk)->pinet6 --
NULL for every AF_INET socket, since pinet6 is only set in
inet6_create(). With an all-zero sin6_addr (in6addr_any, IPV6_ADDR_ANY)
both address-validation branches are skipped and the function reaches

  np->saddr = addr->sin6_addr;     /* net/ipv6/af_inet6.c:383 */

saddr is the first member of struct ipv6_pinfo, so this is a 16-byte
store at address 0.

The history: commit ad84b1eefe28 ("bpf: remove ipv6_bpf_stub completely
and use direct function calls") replaced the ipv6_bpf_stub indirection
with a direct __inet6_bind() call. The stub was .inet6_bind =
__inet6_bind, so the family mismatch oopsed the same way before that
commit; what the commit removed was the NULL-stub crash for the
ipv6-not-loaded case, together with a comment that overlooked the
INET4_CONNECT hook entirely ("cannot be NULL, since it's called from
bpf_cgroup_inet6_connect hook").

Reproducer
==========

Run as root (CAP_BPF + CAP_NET_ADMIN) inside a cgroup v2:

  1. load a BPF_PROG_TYPE_CGROUP_SOCK_ADDR program for
     BPF_CGROUP_INET4_CONNECT whose body is, in C terms:

       struct sockaddr_in6 sa6 = {};
       sa6.sin6_family = AF_INET6;
       bpf_bind(ctx, &sa6, sizeof(sa6));
       return 1;

     (raw instructions, no libbpf needed)
  2. attach it to a cgroup and put the shell into it;
  3. socket(AF_INET, SOCK_STREAM, 0) and connect() to 127.0.0.1:1.

Result on c44104f3642d (v7.4-rc3-803), KASAN inline + lockdep, oops=panic:
  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  CPU: 0 UID: 0 PID: 234 Comm: repro Not tainted 7.4.0-rc3 #1 PREEMPT(lazy)
  RIP: 0010:__inet6_bind+0x9d8/0x1a50
  Call Trace:
   <TASK>
   bpf_bind+0xc7/0x1b0
   bpf_prog_0740b31a883f364c+0x4e/0x59
   __cgroup_bpf_run_filter_sock_addr+0x423/0x950
   tcp_v4_pre_connect+0xd4/0x140
   __inet_stream_connect+0x2fd/0xf90
   inet_stream_connect+0x52/0xa0
   __sys_connect+0xfc/0x130
   __x64_sys_connect+0x6d/0xb0
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>
  Kernel panic - not syncing: Fatal exception

RIP is the KASAN shadow check in front of the np->saddr store; without
KASAN it is the store itself. Master a79543c10b20 (2026-12-24) still
dispatches on the address family alone, and its __inet6_bind() still
takes np = inet6_sk(sk) before any check of sk->sk_family.

Refusing the mismatched family in bpf_bind() fixes it. With the check,
the same program makes bpf_bind() return -EAFNOSUPPORT; the program
ignores it and the connect proceeds over the normal IPv4 path (it
reports the usual ECONNREFUSED), no oops.

I can send the reproducer (a single C file, raw bpf() calls) and the
full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

---
 net/core/filter.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 53c042b..15153e4 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -6300,6 +6300,12 @@ BPF_CALL_3(bpf_bind, struct bpf_sock_addr_kern *, ctx, struct sockaddr *, addr,
 	} else if (addr->sa_family == AF_INET6) {
 		if (addr_len < SIN6_LEN_RFC2133)
 			return err;
+		/* __inet6_bind() dereferences inet6_sk(sk), which is only
+		 * valid on an AF_INET6 socket; refuse instead of binding an
+		 * IPv6 address onto a socket of another family.
+		 */
+		if (sk->sk_family != AF_INET6)
+			return -EAFNOSUPPORT;
 		if (((struct sockaddr_in6 *)addr)->sin6_port == htons(0))
 			flags |= BIND_FORCE_ADDRESS_NO_PORT;
 
