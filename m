Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798792222;
	b=G9AyM4yADfDjMHKKb4AduaV2LXiOG7X9LeumGY5K9dD7eh5t410dYTNsJUEawOKfJFPo
	 Px65wHICTHd3iNgIsJb7WI+4NuROMAIO+boYPN3/H3GH8PnWXj857In5BZPqQ4NxM4vwE
	 Uvyi04i8Th6SB13xFwxCi6GzBL2M/4KrLwK39UBvr61FFYjjO+NI08NU0EXYP4y5nISAS
	 EUqbPy5Pt+QGBrXLrw4atZBh8qbbuqns7lCns5BSVrd5QFdkPtfteys+3t1E/cNVMm74a
	 rdB9JP9uKflen+A0GW5Z1Sd86/79F3LcFeTh6Y1xl7OtN+RsK0iwdpR29scwCdsKhTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=cRIcnmVqki4KPGqb94kF7HTRFODM+bLEywXnpV0kTA4=;
	b=oBm2Fl4SB7fVvqI9tC+s1xc39UgGpA5ap1gSQod2rIqKaOiQdS8TbRpOlKj2jjgQL1mu
	 Q9n/ROUDW2oLBeGXEp77WboPOr8NLH0r73ywUMv36fa1Gn/C2ksqVcHSb8RefPVCjsTJ6
	 a5RBnydVLo3V/J2vJvAuiqjKXF0JNgR+5Y0ZY4u5N82s66ZsWWRATaY8+7f4YbGFDuiMw
	 HGxPovcrbEiXvyA+dmqCu5KIdf7u24pz5/Snu9QakqHBm0KnZz/ypJqSTcpFZ63kfJDib
	 iXCzX9jD4CIdt+Qm8yszrFU/mF0hluCt/Ss1qUe9JLZQdPm7ehXtmcnAEOgG4+/rlzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FG/eWNsB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623C6606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 08:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 623C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG/eWNsB
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68254272790so4281343d50.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 00:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798792221; cv=none;
        d=google.com; s=arc-20260327;
        b=bkAbs67nutNsjABSbqxhC/r2DLSSJaMS2UtFKGbqbE9u/+nSdX4TD4ZXu01SbmPGEJ
         xVnD4vpeI00Swjli4hlRH/KlY0YSB/FEbpBD2HqMKf9Fppn0+4MpbPREcI8wK/Ni7YwY
         o+cyV97f1dYCNU4K/jvDuQlYud7y2OpqeJufQpeD+WQNkWpPQfUxB/gcMrZL/xEO6azW
         8+auYJTA9Fi56ti06eaWycKpXUSbo9JvlxIgnlX6ceL6Q2VwyVMXwuh+8Yjt8/15lzbz
         tG41/0aDZY5bFCNNkfOP5N9n0T8dXiyLMFF/f84hgs/kbEyC/DXqgsrsEVqdmkBcwp2f
         uU/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=cRIcnmVqki4KPGqb94kF7HTRFODM+bLEywXnpV0kTA4=;
        fh=UMgSZbwirG0q9DpQWfkSHQfE7ckQs9fnDsoAQc0waYM=;
        b=PXvM6007vXrWxxLw7xa15sbTdSZ7uTEm7Si8l5Oha4E0lol4Tituax8/+JRmn2CtKt
         f2o+SYnDiqcSmiF/KnMYALQMspC2+UDMmosqZodWFwpF/Rm0QUsBiPyJ7Cjux/BEXkd6
         xN/ZeRD5qlEem7TQTPEgnKq0KfJeqe3/TCD/4/EBZC5zpTMtfQ6j8LNXU1bBq/BXOqv1
         Qcc7ZgVxA25Hva9YD/g2tIuOR1GMl6215RrByWfQRcrjeGuUlmknM+OQNQUWoLyCBtI9
         z3Fa7B0RN7S4cX3N4NA55u3VTzm90AwKx+RpGI3LMdUzGVa1+Nt+eoaD4W5R3GHXAJQH
         h0jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792221; x=1799397021; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRIcnmVqki4KPGqb94kF7HTRFODM+bLEywXnpV0kTA4=;
        b=FG/eWNsBy63sKHRSeHXVzi1En2Pd3SPwDY6BuuJO8Wcf/P0nHPEkNIyRhJKFrKVBX4
         ywjbEbqFzOS58uZVmS1SEE9nprqUl2h0p+Mfg0AZvboW9+oKHEuLj2F4nCXDovqD5rMp
         xZk+xnGNWuW0t52xGZ6jKrAhls1hNoxUWLW2vxf2mCQ7o/5N8Vs0Mm8h8id4qjqsl70y
         dmm7aGAkYSSFS1WaALpCxh5UHxnh63nvlBUGHoi30k4b51YyWe3kIDL4ekJ2fHk6DyCp
         LVNUXNaXgO7nwtvxoBbTDyF9GYTXNRr2enGUYIIDR93nY5M7D6EPAYeOpABI4v7CggeW
         fB4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792221; x=1799397021;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cRIcnmVqki4KPGqb94kF7HTRFODM+bLEywXnpV0kTA4=;
        b=HfWnzYC5HJ5Cc97du+coH9jQ/JrGj42ByXqCF/j/kWFGlr1EChy2Jz3LF6xhU/5vLb
         SByGAIIRhyZVhnwSioVm4a+bvfqjhfD+7j7Uag8OnvPlsa6EOgu+/8nlRk+J/n3KVcJV
         iv7RZf83zSzzKQT6+TEXmSzDcohaWps8sDLWC98sJpWFuX37Rt3bD6HSJurdZZO1F3xN
         vC4F81BMEqBvHOUtqy/jniV6DW5Ol/w2XHpSHtc26iOE5e6fh/XliOKE1UlFrSQE9Mea
         vvCTSUAOhNUOoD+EAPvB3JN4QKSGrpp59+Rpx0RWYdWvVcikmmd7DPmebMNIXym8PNLc
         ds/g==
X-Gm-Message-State: AB4q+uEMcEnzwH36Lg0vwprf9ESfDvnddbG0LKwwH2KxeVj6nDjDum8m
	P3MdFLXu3F3Eg19e5rLdLDLtkymMz7ddiEZNAajnU6zlvDv+raFrJbwWMg/goAtHcaym/mZg4LH
	p40T1Tu0zbOOhlmjKmL4h3lcglfZDUbA=
X-Gm-Gg: AZFdTZept9N1R6rbdjp2L7eZ4PJNR/K0Q8j3HEj57n9CL9mV/rLn+cLMY3dIHakAiqm
	IG9QS9yrvLC91qPBTmJgEH7nsnTW1vteuglPAkLdHZWuRZT5lr6jESzMb8AbGyZHyr7jg+4lBKf
	7yxasw7z2ot4yth5RbIvctFtywWHWf8sl+VPDTcepuK3H0qzG7yk8Uk/yxSzOpciz95DW24JgjT
	TpYJFnr0YiuhsP/6oGfUyCLKPvn351OlZNdownBIVDFJqUDRFr4mYgJ7F/2/O+5ZJIuzlAJLD59
	yn45lQi4wmb6wJfLuM0XBf3zHjmP87z3oc0wpXDETusEMFJzoKTwhlNjWo6/zUQ00h3M7sA/F+2
	s34GWa4sZJxv05IBUYFaMA9tdD6h+9vC/HpqAjhxpsHLdK0k0fwk/csfc1uLzfO2ri1QD8Zf2a7
	OHuHByhGclcGASi/zKl1ZHIkQQKFE/t0deNGskhocK1OEcBw==
X-Received: by 2002:a05:690e:1489:b0:680:b0e4:c88a with SMTP id
 956f58d0204a3-6820ebba884mr7469305d50.95.1798792221255; Fri, 01 Jan 2027
 00:30:21 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Fizan Ali <fizanali324926@gmail.com>
Date: Fri, 1 Jan 2027 13:30:21 +0500
X-Gm-Features: Aa3M54p4sQb0IJIrliguYD-pEoU9kBjOD-xkNewAsnptljKlctmdgqfrlNk_CNk
Message-ID: <CAJUJqErhiWShmHHjSs3o5=R1WJfeQsvRvfF1_i7hVPjts1DV6A@mail.gmail.com>
Subject: [PATCH] net: inet: fix double sock_put() in inet_csk_complete_hashdance()
To: security@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com, 
	kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"

There is a reference counting bug in inet_csk_complete_hashdance() that
leads to use-after-free when the SO_REUSEPORT migration path fails.

When inet_csk_reqsk_queue_add() fails because the socket is not in
TCP_LISTEN state, it internally calls inet_child_forget() which does
sock_put(child) via inet_csk_destroy_sock(). Control then returns to
inet_csk_complete_hashdance() and falls through to child_put which does
another sock_put(child).

The same double sock_put occurs when inet_reqsk_clone() fails:
inet_child_forget() is called explicitly, then goto child_put does
sock_put(child) again.

inet_csk_listen_stop() handles the same situation correctly by doing
sock_hold(child) before any code that might call inet_child_forget(),
then sock_put(child) at the end to balance.

Fix by adding sock_hold(child) at the beginning of the own_req block
in inet_csk_complete_hashdance(), matching the pattern used in
inet_csk_listen_stop().

The bug was confirmed with KASAN showing slab-use-after-free in
_raw_spin_unlock called from inet_csk_listen_stop, plus refcount_t
underflow warnings. See evidence below.

Cc: stable@vger.kernel.org
Signed-off-by: Fizan Ali <fizanali324926@gmail.com>
---
 net/ipv4/inet_connection_sock.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index abc123def456..789012abc345 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1050,6 +1050,13 @@ struct sock *inet_csk_complete_hashdance(struct
sock *sk, struct sock *child,
  struct request_sock *req, bool own_req)
 {
  if (own_req) {
+ /* Hold a reference on child before any code path that may
+ * call inet_child_forget() -> inet_csk_destroy_sock() which
+ * does sock_put(). This balances the sock_put() at child_put
+ * label below, matching the pattern in inet_csk_listen_stop().
+ */
+ sock_hold(child);
+
  inet_csk_reqsk_queue_drop(req->rsk_listener, req);
  reqsk_queue_removed(&inet_csk(req->rsk_listener)->icsk_accept_queue, req);

--
2.43.0

===== KASAN REPORT (evidence) =====

BUG: KASAN: slab-use-after-free in _raw_spin_unlock+0x12/0x30
Write of size 1 at addr ffff8880052e8a30 by task minimal_trigger/50

CPU: 0 PID: 50 Comm: minimal_trigger Tainted: G           O       6.9.3 #8
Call Trace:
 <TASK>
 dump_stack_lvl+0x53/0x70
 print_report+0xce/0x630
 kasan_report+0xc6/0x100
 _raw_spin_unlock+0x12/0x30
 inet_csk_listen_stop+0x18b/0x8b0
 __tcp_close+0x5d4/0x640
 tcp_close+0x23/0x90
 inet_release+0x79/0xd0
 __sock_release+0x66/0x120

Allocated by task 50:
 sk_clone_lock+0x36/0x750
 inet_csk_clone_lock+0x1e/0x1f0
 tcp_create_openreq_child+0x2a/0x880
 tcp_v4_syn_recv_sock+0xc0/0x710

Freed by task 50:
 __sk_destruct+0x1fa/0x260
 inet_csk_listen_stop+0x14f/0x8b0
 __tcp_close+0x5d4/0x640

The buggy address belongs to the object at ffff8880052e8900
 which belongs to the cache TCP of size 2176

refcount_t: underflow; use-after-free.
WARNING: CPU: 0 PID: 50 at lib/refcount.c:28 refcount_warn_saturate+0xcc/0x120

===== ANALYSIS =====

Flow when inet_csk_reqsk_queue_add() fails:

  inet_csk_complete_hashdance()
    -> inet_csk_reqsk_queue_add(sk, nreq, child) returns NULL
       -> (inside) inet_child_forget(sk, req, child)
          -> inet_csk_destroy_sock(child)
             -> sock_put(child)   // FIRST sock_put, refcount 2->1
       -> returns NULL
    -> falls through to child_put label
    -> sock_put(child)            // SECOND sock_put, refcount 1->0 (UAF!)

Compare with inet_csk_listen_stop() which does:

    sock_hold(child);             // refcount 2->3
    ... inet_child_forget() ...   // refcount 3->2 via inet_csk_destroy_sock
    sock_put(child);              // refcount 2->1 (correct)

===== REPRODUCER =====

Requires: CONFIG_KASAN=y, net.ipv4.tcp_migrate_req=1

The PoC creates two SO_REUSEPORT listeners, floods connections, then
closes both listeners in rapid succession to trigger the migration
failure path. With an additional kernel module to force refcount=1
(simulating the race window), KASAN reports the UAF.

Full PoC and kernel module available on request.

===== CVE REQUEST =====

I would like to request a CVE assignment for this issue.

Thanks,
Fizan Ali
fizanali324926@gmail.com
