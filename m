Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709191;
	b=lmOkyXNR7IS1lDXXE5zysjXHCrF9Aolgg2npKzdP7dE27bFS/WSQ51bwrIhopqGHE9/v
	 5/QIvixcNSZNLXdTcXVY+s/r243b2rr6Zax4wATYNr75lJkt1X2lMxDHkIK5vMhOO4D8z
	 1eqORRcafq4qABrrckJAO1J8XJYQaB3gtxy5bOIhqO2iHOLxuOoVNSPFnPYZ0Ng1FfgDG
	 IWFFH7kFtbir6CVto66jhad/ah2u2psPs5jULxsBs0zYu1M8MbyYmEHunc3gGyvV+sAa6
	 VeCSrFLEDKwHRYv6c7NvEB0Mf8uKGwoYBDPutbwwm5fCXPLLHbEcfEmoy2lHzJRteAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M+38eVzIXNMLdyfYOevhJ4AXYWqsNXLC2gCJJCiwF3g=;
	b=Ce0yFllobzdgdDqkYze9i7oMeAPaStadxO2jKVg0SK9fmJqbAy9WjWYq11q2GUOUH0vp
	 AJM1cTw1e77lLR3UMzRRYM2CIdQsj53/kaD5FcjUm5pXY3ZVlyK3QsGAYMPqeTh7pVobV
	 zz0w/hwdn1fB+fXJ0DT8cPGTh9KMZMWDIDx0HRE4M70dzFo0uD1A6tlw7QaAyjy1wLMAP
	 IzvaEVU97p+zT2HAi+cXKcRle18OP6puu6PC8ePbk155Ky5zzwmFHHKi4qtBa+ThebhbU
	 D/tdi9lzKZazNYZJl7toOCBKWU4Scsn+hwDCpfnQViMhaNywsdS/8T/5OMNZthsJo2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVuvHtMo;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0047B606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0047B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVuvHtMo
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso513832eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709190; x=1798313990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M+38eVzIXNMLdyfYOevhJ4AXYWqsNXLC2gCJJCiwF3g=;
        b=oVuvHtMo2WFYJdPaxYESVAzMIrwbZWxr83OfUXPfhGBQuu3IxyKkWJmlzekscsh86K
         EtssnM78cqDs54jNVbda2LAPBtWPhw6k8PTIaX+k432utKoblKXPO3PTbTMDuVSHwZ6+
         GMjiNuF4aqiJMZ0uep/QmwH0blCcWcIGRJw3KzRRhgicJeF8pgjO1Qfz/biWcbMppq0O
         YWPBPIDtPcALq2YANeB387KOWNa9RgeFIdgdZCNj2ZqF6ggstaLQvky4cRQKRmhGABov
         dHsad2NAe40grVMBmFe7XQxuDkMVHrfLLmhFuyBmMa3sSccSgImCboJChE3yzAG0aYwN
         enVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709190; x=1798313990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M+38eVzIXNMLdyfYOevhJ4AXYWqsNXLC2gCJJCiwF3g=;
        b=P4iNfHz1UdAm5Sce7TKJY1dAcIwOEFecv/L7uBmiOHBSkYsSISeZ336t5Z389e1Seu
         PzKhILydcVhEkr1BY8MTLADFvjPJAFZ+knWv5twvA3JpORxgZtZjoBRPLsp4ALvZWPpe
         IeVhozjqZTc2+aq4pI/RvAtvz6Ta+3qbTHxvMtDcbL+4vRpgIjTbX9Jy6Sl9ObJQe5de
         CkdDc5mbFu7wauCq+wYf+8iSfZuAsAR5CSZy1Mqh3h6pNU/tOS9HJZ6yGisKngRtbgcK
         VkswlyCfp94+VFcIv5fclHspCJwtLA/07eLZ77sTZrM+FAWnebpW+CbwodfT/h8as1Q9
         HcgQ==
X-Forwarded-Encrypted: i=1; AL+hErFD/SFJ09M8uIF/14BQHW26ztlA7yl2UO7TLVXSYFeI5HtZjr3j+7lK9npZIQpjZzy6O8rlzRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIFDOtcN7tzSC+DO04+JGr3UQkHZy/9vAA2LcpnpTcZhQuh6tu
	jxneUnZwi9A7l5QKwyjRGtlGhXv8l2K1U9FM4BrZ9quWm/RVJjZ5KhXd
X-Gm-Gg: AZFdTZemHySkuYlL+2bPk/ZH4ecWVl3WjrJP5mEPu1nh9AIiumoc2xiSnmi67LK4Zpe
	LkO65P0kEZ851LwxoomVi+c9BMztgVw41S4UuqSgVF8hKZlpXxTQeTkmWe5oUeJ4lUtBw7bjBxK
	h1Z9Mq4zbaRUQVykde5JUiy0H2Wl0/hd4epdQjVDDUn4CzJjrMabTu3SYFd39yLU9eK3IxiWB6J
	L6ot7RPrd+hLOyL7GBcCOMk9cGCF+LuKVIVr76iQcfpmdoiAhFRRU5fZyq40RXn0v1uFF38b/Ju
	tNBqokyi//jfMZYjGYuL/ZAPwWK+006MYD3FPrEPUPuTIMtfyaUqspcBu/Hx+1CrmGUdLs3fEsT
	gLvKKdCTx1nlwNslCiS8t5WmyG+nu2R1OWoRC5V2Vp2Oo44TusQroNRJakkbX2EdBK0DXUn8KwE
	IDLl1tWbHwlC0CM72pen/JgIrSQfIqvlngLA0xkxTlcCipci6kqzNqptP2yTBFXJuXEgAGoqrlm
	aH9XWoZpl/FSx/vztpU8BzGv3CYrEVWoUzG1fBKdFK9dJjgsGqq8FSVmqh06ht3SeMg1OYUpfz7
	4lN+8UJImTcigro/fMXkSiqGHPlOAUWYyNwURgC1nhVIbueZTzAM40prqb6HVlTuK7gxui8SDCi
	xV8IjjGUvd9T2vhzUb3UUd9s=
X-Received: by 2002:a05:7300:4305:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-38a9a0d3c54mr3744631eec.7.1797709190014;
        Sat, 19 Dec 2026 11:39:50 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade2d5sm8049138c88.2.2026.12.19.11.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:39:49 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+c4bff1ab7d214997@bugs.sh,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH bpf] bpf, lsm: Reject sk_storage helpers on untrusted hooks
Date: Sat, 19 Dec 2026 11:29:14 -0800
Message-ID: <20261219192910.1142731-5-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

sk_clone() runs security_sk_alloc() and security_sk_clone() before
clearing newsk->sk_bpf_storage or initializing newsk->sk_refcnt, and
sk_prot_free() runs security_sk_free() after bpf_sk_storage_free().
bpf_lsm_func_proto() exposes bpf_sk_storage_get() and
bpf_sk_storage_delete() to all LSM hooks, and
ARG_PTR_TO_BTF_ID_SOCK_COMMON accepts plain PTR_TO_BTF_ID without
PTR_TRUSTED, so calling them from those hooks hits uninitialized or
freed socket state:

  BUG: KASAN: slab-use-after-free in bpf_sk_storage_get (net/core/bpf_sk_storage.c:244)
  Read of size 8 at addr ffff88800ee8e500 by task python3/127
  Call Trace:
   <IRQ>
   bpf_sk_storage_get (net/core/bpf_sk_storage.c:244)
   bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
   bpf_trampoline_6442563747+0x65/0xfd
   security_sk_alloc (security/security.c:4577)
   sk_prot_alloc (net/core/sock.c:2284)
   sk_clone (net/core/sock.c:2517)
   inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
   ...

Add bpf_lsm_sk_clone_security alongside sk_alloc_security and
sk_free_security in untrusted_lsm_hooks, and reject sk_storage helpers
on untrusted LSM hooks and freplace extensions (prog->aux->dst_prog).

Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM programs")
Fixes: c0c852dd1876 ("bpf: Do not mark certain LSM hook arguments as trusted")
Reported-by: <co+c4bff1ab7d214997@bugs.sh>
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
Context from prior netdev discussion:
  https://lore.kernel.org/netdev/20261207171102.3101477-1-bestswngs@gmail.com/

 kernel/bpf/bpf_lsm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..3200f4b342f5 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -262,8 +262,12 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 		return &bpf_inode_storage_delete_proto;
 #ifdef CONFIG_NET
 	case BPF_FUNC_sk_storage_get:
+		if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
+			return NULL;
 		return &bpf_sk_storage_get_proto;
 	case BPF_FUNC_sk_storage_delete:
+		if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
+			return NULL;
 		return &bpf_sk_storage_delete_proto;
 #endif /* CONFIG_NET */
 	case BPF_FUNC_spin_lock:
@@ -417,6 +421,7 @@ BTF_ID(func, bpf_lsm_namespace_init)
 BTF_ID(func, bpf_lsm_namespace_free)
 #ifdef CONFIG_SECURITY_NETWORK
 BTF_ID(func, bpf_lsm_sk_alloc_security)
+BTF_ID(func, bpf_lsm_sk_clone_security)
 BTF_ID(func, bpf_lsm_sk_free_security)
 #endif /* CONFIG_SECURITY_NETWORK */
 BTF_ID(func, bpf_lsm_task_free)
-- 
2.56.1

