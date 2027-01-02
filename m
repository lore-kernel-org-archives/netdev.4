Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798892457;
	b=rSjY2kUAIw+UK2/SIFZpLVqJtw+MJ88WmhfY3Ae6xIYUjmxcAWjrdPFjkA2OmaOrsf4m
	 XVAftyEPoZyUazBfsO7JknonY4iPAv25rfM/DdtB/i5Gbv3k1/RScasJ5nQTbtBAIBLzh
	 ljvFCDrO6EZCr2xb66xwezc8BKuK+SjsLbJT7qxpa5qlxM/Rc6H58V+5gSWBRZWcs+23T
	 2a3IiTRihnfvPxlNNqyThANsfwUQAC+LP0e8NGfNahbwOsqmSZZuiT1Vfyvgc9JqxVytx
	 yd2gEyF065k26QagrgacJoRzw44S1kPuIT9Emkv7puFr/saB92pcMgX4Xcaz+nCMVSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YoCZVmw1N+PobYaVjU/oWQZrybH6Itf+IZal90468J8=;
	b=bEpZCdwldWlZluev/4KFSGCiYNm8RRHzj47co3tEukBEOgBG+hdkFYeqvZcVwiyQUyY+
	 haEx0JpN6Yldkfj2rylv2MgpnKlqjFSzZvFymf87ua1pInWNFG1qvdAKqd6QsGIMoiuDL
	 6Mc2n64smho7Vq4nQ31+rYLvCyKn6fBSPtXzJvyRWCjLbzyGKDqg1tJ4nI+KGGWx2u2q8
	 ZSopANcJYAhMMRWzL6UrR/bGJwIlAFe/DDG/71Q2KhPx1AtOEqDUJ+IqUZFcCHeVZSXGj
	 vKIJQ+DfiQBJuP/Ysa27z9sRL3yTIT1TBK/lkgyZRDJdvcGnOh77fynjYI/ykpP5w3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kernelhacking.com;
	spf=none smtp.mailfrom=kernelhacking.com;
	dkim=pass header.d=kernelhacking-com.20260707.gappssmtp.com header.i=@kernelhacking-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D0l0enKE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B09606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 12:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B09606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kernelhacking.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kernelhacking.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelhacking-com.20260707.gappssmtp.com header.i=@kernelhacking-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D0l0enKE
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5603d476bc8so106898661cf.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 04:20:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798892456; cv=none;
        d=google.com; s=arc-20260327;
        b=dGdwg3xA1PIZrwcmkz24q16NyBJzqXnTI5jD15SoL2zU/3CQj1aaLazUBFK4N/rqjZ
         yVT1s6hMHUshPDUnmqUzhy4bmXwuHiEgURUFRh9DH/TVR92I9vbXOvhS928smmY3EyXv
         9dZh8gItAvmCHGRFXyEjhKhBHIC7947znqUoRj0KRdqz/WbIpeKG+KEzhXqjBMW747hR
         8kiaGuh45MkZQBTUv4Yzt0md0DIA2KJy2gUYFmSqWxMC01ITL3tPxx1oHFSfH/zhNOLZ
         9JF4vReEU6c3cngFEnP/Veouc2PtvfctocmRgNyzOzeVdhxJQGc7WrEgTGcG9pm2fRjL
         xs4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YoCZVmw1N+PobYaVjU/oWQZrybH6Itf+IZal90468J8=;
        fh=xIQKVwvOQKyNnLkgpM+LfYP6KMTLrcz+nxfXzbIQD+w=;
        b=n+IWqTe36fzhhwXKtRRP8TaiRXjqjSQlUx3xaM8SHG7B7QWpgXqNQmhZ6F3jTXwSl1
         9qVpqnm2z65+hDxDzI3Lrxo8cItEjFs7lguigQgkE/WWBjGuAEhjD2fZqENVIwKv1ppO
         KLmslF6xmlTiW9cojK6XHk3jgqzmee0Dq0o4A9c3NWc7iMa8gvPCRLUP77n+TgHndban
         vKopHI6YT41RGSJc6nVNg7VVxXDL3UEC80MM+ykMjXyzp6rBTNnqaDDjQTXnpeu3xXnz
         ZMjjmywa+6zruRBWjdkisK5lniVhhGO40ACtDx0MJ+e5Zn3U8i8+P2K+JYCYILjMLM7q
         Hwqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelhacking-com.20260707.gappssmtp.com; s=20260707; t=1798892456; x=1799497256; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YoCZVmw1N+PobYaVjU/oWQZrybH6Itf+IZal90468J8=;
        b=D0l0enKEJ/tOD8iirehbfevKao5EvKv5BLxmNNpSq8tjXyN/Y9FhEyqxVncBTCGZvu
         mdQFK06HXA4qiIEjv59kqplt+pCOLgA1wWmAiliNA7zN77ITHpBaRJsRMQGR3U69qy41
         6ZaU0A4wk9xqIm4hkMKL1Cb8OS6Rz2fxJGWRnbPf5s0Kxq/c3fs0NLoAg44qNmxv+inz
         jnyuhcvXcT7x40zHR9jWLNeUcYvpHAKAiFfO6IUj714S6r8WTxt4l/TnJBtTgBFZdFO4
         1C7fR2Ft8FB9pkJRjK0dLbvpyVFQQ78JR5A8py908eBo4A02/QHBTimyslTpO+9fFWge
         7KwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892456; x=1799497256;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YoCZVmw1N+PobYaVjU/oWQZrybH6Itf+IZal90468J8=;
        b=Dh7GdQWnUvstq/wRZtjIE/pudTphf+V1iQUQSozhDfJIm/BgdtpuHg+GqJmswsTcVD
         fnCAgEFt1TTUfkwOQi/MTVWP6H/78X+cZMgQ+Pja3YwvVfnvbj0vRzsEsoZGtWNXdFu1
         m/dZZD4AcRm0lSPOkDlrFguHPyvcBjhoFyASPFSmHKeYDq5LWFz1OPLfgxiO6T9Pd2K4
         aPEpwrTHP44EKV0FWQcVsuuIqTu+j3YfkLwzwvTk3BaSuUVaIkbs2I7qOf2nNh2VnXv0
         dgxLpM3JZ8D60nr9R8X1kZRYjDVr47kR3rck2PZrGODe2G0EgVcgEUhFO5xq5O7KPfsx
         rxbw==
X-Forwarded-Encrypted: i=1; AL+hErGstT1A8IUus/VQzj8FvqR5Y6pDKDJCQUBbCwSlq7N7X0R4Rqbj/Fu13yD1lgFGFNBmrlBVc0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uERYWoM+2pgO/OHjCE6m79Two1732sSFNZNRB7n6Ay0dhp5k6Sy
	uwee7PpOwKb+d7G5ROboZFX67piPa6fpr0jj/90GlfLCzzATISl79De1ZnSH7nTho2qn+6uk05E
	dVvrDD24obl539NRX0IS2E9UNM0YmN54ommWCH+shww==
X-Gm-Gg: AZFdTZfCROXGcx08XMFSkwhMCJpRTnA544258x9TJ8t/NBsiMlsbdMV1jYKnxf+N6j3
	3Db73AkxHPNFPUkPgyMDAOmmlVA9v92L6jsFeuEjt3NtB42/ehLUiYUl8pXfnl4HqNSlVyKAsue
	PC6+ECC7iLMMLWdxTvkgEqPFdyV2wVTBO45d0csn2J++P6o7ojjBCKXoHTsMadpvjETiRr40QaU
	8B01CT/QJVYUusmaUyBcQAqDGAkOrc2rIiA1YAoOo1BJ/b7bIkp9SPufnwUucA8eL2OCe1Ra9K6
	QSHOquQx5OM6oRkEhcaxmsAi4tOUhLjKxNL3qdqTD1Z43FhsWrmW/fTqZ1a1R+p2w+STr9xcCtA
	IIrG1ig0eY4HNvUIqRPJQNgTyzuUnnYpF6t0Z/7D+LD+qe3RNV4Mg1WScMN1bYcHvjBm88kFNU3
	SU3FovtHYXlZhzcuL0bWR7QrgcefXfI7Klaj+z6HE+A1AMG3s+9nrd4JNByZ1E+ISz14FJbyZpm
	5D0gLNx7NCFDXWnNmL7
X-Received: by 2002:a05:622a:5cf:b0:562:4c33:d4a4 with SMTP id
 d75a77b69052e-5624c33d63amr225980561cf.1.1798892456069; Sat, 02 Jan 2027
 04:20:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rodrigo Branco <rodrigo@kernelhacking.com>
Date: Sat, 2 Jan 2027 09:20:45 -0300
X-Gm-Features: Aa3M54q1E3oTLR2N8oI121dfuH2QoAEJ4riSEhxayfIT9GpOpKezmi9lIdFnzIM
Message-ID: <CAL6-1qVMrDoxYE6O2ZhofDQK4MZ3NyJNZZPb9_jRhDEBd=2TxQ@mail.gmail.com>
Subject: [PATCH net] net/rds: prevent potential spectre v1 gadget in rds_set_transport()
To: achender@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
Content-Type: text/plain; charset="UTF-8"

rds_set_transport() copies t_type from user space and checks it
against RDS_TRANS_COUNT. rds_trans_get() then uses it as an index into
transports[] and rds_trans_modules[]. If the CPU mispredicts the
check, both arrays can be read out of bounds speculatively, and the
value read
from transports[] is dereferenced.

Any user who can open an RDS socket can reach this code.

Harden t_type with array_index_nospec() after the check, which covers
both arrays.

In a user space model of this code on an Intel Xeon, the dereference
never ran before the check was resolved. Build tested on x86-64.

Fixes: d97dac54bf83 ("net/rds: Add setsockopt support for SO_RDS_TRANSPORT")
---
net/rds/af_rds.c | 2 ++
1 file changed, 2 insertions(+)

diff --git a/net/rds/af_rds.c b/net/rds/af_rds.c
index 021ce6830..b869dce7a 100644
--- a/net/rds/af_rds.c
+++ b/net/rds/af_rds.c
@@ -36,6 +36,7 @@
#include <linux/gfp.h>
#include <linux/in.h>
#include <linux/ipv6.h>
+#include <linux/nospec.h>
#include <linux/poll.h>
#include <linux/uio.h>
#include <net/sock.h>
@@ -384,6 +385,7 @@ static int rds_set_transport(struct net *net,
struct rds_sock *rs,

if (t_type < 0 || t_type >= RDS_TRANS_COUNT)
return -EINVAL;
+ t_type = array_index_nospec(t_type, RDS_TRANS_COUNT);

/* RDS/IB is restricted to the initial network namespace */
if (t_type != RDS_TRANS_TCP && !net_eq(net, &init_net))

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
