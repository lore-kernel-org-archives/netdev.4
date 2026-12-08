Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718646;
	b=3H/oaTP12Vny68nT9aen/VekzvZv9keOGyuZXMo/nV5ABron3RbsxPnhfLFmqrUvCzjL
	 vZxr33aeq2wS6Dl2J9YZ3T948GJW0/V3uAQWZcAF0R0qhP+G4R4d0GZoy2Yw1Y5fsg90r
	 ypNCYN85RMCuIs+dloZHXnHvCG5avkJc9/8RuC6dpCc4P7T3+/LUHcTOVf6LjAhCjkAR3
	 2Tm8+cqVf7XpPJ6C5e09j7p9mOqu0XHFMP68S6aYZ68QM95LLRRwSrVpH/6kv202GUwdC
	 22s4S4JQ2M2ejRlNRwQlaArv26E8btwLF83NwO+ptTZcbuRd8Go5lB3luOOa3/7VOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
	b=PGrTLVhY8iohYi07qCfTgloSVdeSaVVlVGXL7l/IbiSa+yAenFenJCKHwUbU65V+0P+c
	 YaUokS1PaOMT+V3z/Iw4D3kD4xpFfgDWM5yuY04ZouCE0jbM922+Puwz5ibPY+JUdH4T/
	 qQV3QhRgFzPYTFYk07sq1aqzIS2zFCtO+FrFFgB52yHCvU7F6eiWnOz30LwMbB68Ml1G2
	 ND1zWsykZwdJYqlG+OVSMUMp3HPmDpoFzChL/oTrDlhBFArN8NmGCnCmHE1/zLYJGXPxy
	 5oOEsJfuvnSnPKF/Y7JYVV+qKcIa2pK8ZUZ/GP/1zEQ8FOWsZIF5i3NLPRReiWPWiLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU5pByvN;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB388606A336
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB388606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU5pByvN
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f05b465cd1so29426465ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 00:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796718645; x=1797323445; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
        b=BU5pByvNIzNjfE+6Dudg2YSaTGeW53zIkZ06q+IbftMdCVgPMlRR0E4QMDSrhw4LvY
         uoDjdTOzExarc7MNWllY2drDFXiDTYPLBHpIdZbGniVhUQQ56499dHoIdtT+R4O6e+7j
         oQKB7RK4MbqlOQ97GWfXw9MjEYL/mPJynhsdqfwgXcpzYWn9I+S/dmqXTTuNNPvxvH9H
         4UfLPNpUTueWNP9BjgbFu8WquxZXOM49Z9BtXXhEWE5wggKJAPylj5qKLWPgC1Gdnhpd
         3/cxk3IRHzpNHw8PxDuO/6dG6TiX7uHyb+CEMtBdktU5bfUc+jrRQIlvBEGKhkGKjwkH
         Ccww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718645; x=1797323445;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
        b=zLPbXkdtnMoKr+wH5FzQ++hL2Y1ZIL8X7sXKi7T81fiXw/BKbYDA6V9DlUY3aAUCrK
         6ATmfjkhJInx74A+5OqS4kKU8Y5/e4r1gRuWwXvhuyr1UaLlAFDTQcCCsUtWYngq1HFM
         O5NL9XZn0AZxL8kTMewSu1E+TclY7p5rf6m52dtknyAKG3rcEvYUuelGt4gs2XLcu1eD
         axF8t9T+TtiWx9O+Ayob9TnyX/jugJorIVc8OvNAApDc2p+C2AD4wHgEksDKKIJ+nmLH
         yCkM/lLL+rGt+Wlo0x1suDcVyzk2pciXug94+NEE/AHYpujTwmN9G/7/uNG0gE73pXzq
         kpCg==
X-Forwarded-Encrypted: i=1; AL+hErGXVC3cVvKviixrhxCyBrwQlNXTWRlKjUC9iep5gI2KoF7kR9ruqBREFpurgk5P2PvwvntVvmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uM80XmdbT+tktOQj1NVaLVoZ5TKWevX0rJn8hoMkQvWRA5rQl
	K3bMKM+PnijskWq24i3GOpy9IiR9GV9i0cOIYNhGvxjworB1XNmgPS2J
X-Gm-Gg: AZFdTZf6RbUAR3vnWqzglsStExI2LA5hWt8lyhMExNM/RtV6Ii9jb6RHl2SlFON5PmE
	pZY52m+quZKUM8fOqayJ/dKu1qPPj5Vm0d1GpqWrmipE/Y+DEyp5VId6hBeYe5IBNDZTtd3mctE
	CAJi3h6JbcE8A6kfdH9Qs+EAl/Ywn2oEl4Em9daUtw7AgtqAf598P3SRoFsx6Owc0fG9m01wc5B
	RTvK4lwcvVVvQxh7M+rXVHGMEvXAxT/YyvdI6QtMk3O5EWhVOn9e28S07CUcDDV+nvtlXyTKkdi
	FGycU0oUipiIne4trEQ1UOu+qHnMvpzwA1xGEQbSJBX6GUqoBVi26W6+seUkzfinkORqfiqnO6v
	hxx8sQ2iZL0FaDuk4gXKpQPGIOkNgV5ywxh+QEORbyzc+EM7+GqufA5H/0qXBPeo9Hps0j4Qme2
	53FWN5V6saZu7CXrDqAQ9/J/NorDYxXMKPeiLv36UgiErRj0vd0JuwteWZWDvQFsSnOd1ehh2bs
	lnE9XgRN+1CDRbu1Hfl2uIxy2el7zQVyA/Ra5KkoG0CiLNKJ3Bycxqi63ke9Vp/AGLYEmQAUggE
	47qigOKIg2ZIl2OpBqJcw3TDJsudrZaIHTEmMaEuiUnjFLhjFXDATGI=
X-Received: by 2002:a17:903:22ce:b0:2f1:6fcf:fafe with SMTP id d9443c01a7336-2f1ba2588e0mr116151365ad.61.1796718644710;
        Tue, 08 Dec 2026 00:30:44 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e7a0sm63462145ad.6.2026.12.08.00.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:30:44 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject:
 Re: [PATCH net] ipvs: adjust non-SYNC hashing after late destination binding
Date: Tue, 08 Dec 2026 08:28:40 +0000
Message-ID: <f9d2087e95994e3fb7bfbf4bac31ed90@kernelpatch.local>
In-Reply-To: <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
References: <20261201110012.77694-1-alex000young@gmail.com>
 <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello Julian,

> Should we instead change the condition as suggested by Sashiko:
>
> if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED))
>
> because we try to re-bind only on sync message.
> It is even valid to check just for IP_VS_CONN_F_HASHED.

I think the HASHED check should guard only the hash-key update, not the entir=
e SYNC inheritance block.

ip_vs_try_bind_dest() is called from the synchronization path, but it can ope=
rate on an existing locally-created non-SYNC connection. That connection stil=
l needs ip_vs_conn_change_fwd_mask() when the forwarding method changes. If w=
e make the outer condition SYNC|HASHED, the non-SYNC connection would also en=
ter the synchronization-specific inheritance path and clear flags such as IP_=
VS_CONN_F_INACTIVE that are not part of this fix.

Checking HASHED after both existing branches gives the helper the locking req=
uirement it needs without changing how flags are inherited. The patch therefo=
re moves only the hashed-connection update outside the SYNC-only branch.

Thanks,
zhuorao
