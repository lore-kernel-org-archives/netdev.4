Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366275;
	b=2XjyCkXvs6oTvBat+quY3rZIpqX0saLM4JP8VO9gASyuiVBE17mmPLviIyp0UUJvjEtl
	 AnTZy8LbsCZJozJtFrUIgV0QzJQCa7rn9nzSZJ4c41w8ag3XjUd09fbqUgzv8JatbvWV/
	 hUmx66XhE2/1+wpXpR+ItT/+kgv4ejfyv3NV7tdoCthxe5SmbAeK+ia4+AnP1rPuqKD1o
	 fiTRalFifvzX38zcyDgKeFetOa4hD76SSn9sRWwzT3MLFeco1ib1A0D+B+a8HvINR3xaU
	 7Z5BjcdvXwM3abqE9suQKs9ZtO2np7mbYmDMwAt6pyPLXnQIFBZ1YgppATe5wDRKe8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O8oeaXqixI3W8QVM4QRALIXJus9pIvAoywAcNItvTAs=;
	b=uN1TrjYBEJoB9NaWA8J76xNmFYOQIdPWcOPVOpqVZ2jmhkgWUEPrhU5R8N/vK97GNJsh
	 G5m1FWVJYyzjKE04l3A8AXw2AzuPBA1gXdDKFWvQ1muGa7DMA3GmYNuFS2bHGsKXBDmuE
	 7tdJU8fuBIaTzXIwmM53XnX7k0SVdEKA0NCicGP1da8qQavsE+SrXfKo90I2LG/JGLcta
	 46tgIxVPQHUfw/TUGIh8DRz4GScTApJfuWP6/5kxcb+BNdUAOM+vm2jiv+r1uv6gSw7ls
	 CilkjHQvC2o29eOpNxOuevXPckTa6U132UVbd2br6HRTpUjioDOonxJq75S+mqijrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E20mWrDH;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680A3606A68A
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 06:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680A3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E20mWrDH
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso3819815ad.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 22:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366275; x=1796971075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8oeaXqixI3W8QVM4QRALIXJus9pIvAoywAcNItvTAs=;
        b=E20mWrDH4dIUSOwLnjHA2no31qLrhFXiwP+/k/EKv2vAmHVbdszTTMx4BeM/D5PW+4
         /2jTwEMk0hRjxS9/WP5izpCbOqVPV3YwdRIwuazIgufTbCDcBJ562KPZwiEsGYxlmvq0
         FNDTOx6DdOY72f1bDyo+gnW8NledFsMg+0Kv9wx/2PTudvqtr109/rbkIqntqFifumMS
         Fg/zleq69T+jITY69Ofyt5GfN/Ac7qmXKZqzFMylbj5a2/5ESziRc3Ade7EAtXJ+oCYc
         rBi5G3mn+OhbHgxxxmKUCQqUIbcSrPfhy9IM4X2K9haUsW+1Euss1oKyzeycFxaUu3Mm
         D+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366275; x=1796971075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8oeaXqixI3W8QVM4QRALIXJus9pIvAoywAcNItvTAs=;
        b=mq11KJtQMnIU7VYpFdkAMtf81OFajmkWZANwmST3EaXoy9Im809tvyOWHaiUx58ut1
         fQtFGiTVbRVDbipcMf9dYiC7oof1DGpaq4FuG7zl9RwP5LsjVIfQryl2u8lzdJzNVrnz
         nlCaT5g0zxCTejb+8RZxyDLO7YqPRKWxdl3aU1oHvQXuxRNWR92fmt2AOE6p9Ejs8+M+
         pk0gcWFE6FeUwdY0ShJmB0V72cxigN/imz1R2atwp5zrDiIyv9ry1TZrWf9cpNIDLqxP
         cfWA6pYj7SCDKaFhAwdBTbOKi7azlS1ws7VuqZd0tpQz69psXy6LgcYOyAYs51cPq/DK
         Bb5w==
X-Gm-Message-State: APuU4Z/YtcZrlvPpexlAJMgmqrIfThW5+PA7pxDZrujiEt0ar0czEjqZ
	NH6pgvct1YMPBfikDxZ9JM4hJ7mZQWSub7IiX+Yvbn1Tna17JCkxLyPWY+HCkyd6D6g=
X-Gm-Gg: AZFdTZeol1GwTNHOPtm0HXzb1TACRltQPsvNrF+2vWxoqxaaWMAF4/MVjljNOY7XdKJ
	h6IjKt5+263DGgNj8F3z0tFR9Qz9iyc26Nhyi2YjauRLO7j91I7QWSUufgxBxU3nlJyMLgKYFed
	VYG59J5g8DR6aUZM8S/j+1TzqGiCA2uB1v2nwRn9a7DNB9wKT+mXsbcI/9UGvB5CkMrb0Qzd82H
	0PrJ94QJv/tp893oIZ3mZ8oaH5IwFxYO45mhuf8j/w3c0VLwR4R6JZyFxEiAhG2viD8SYlblOeG
	s2uFsnOjqC0gXKn5eSmNwSZk50SfDRiddJavnoyyMW4vpUsnssL5xtHH5UVW2E0XI3tOL8aYlpX
	Dl8woCROJPFsnQEAyp2Xln2odYwohGxIlOc/9wkpm0DjL/gsTGpVigs17Nn51xl3xvbrL7+aFdR
	wOb1KZ9VdZh4ZgKHWoL0xS/WCA1NV3GCQbiP96kXSM7jrLIDY4o0V0M7esei6Oh2BnF+lIv6dY2
	TYIcy2xwnnXKqfIyDCgZgg6LRIHBZx8Bl6XUgI9Us+2AzeGNezUTHVpNArKRqLM1+iOvcR5eeZh
	dG12bbk1RCA37WuKXNT2Ekx834xEAvMzYYb5X/23mQ6e0CgutQDyGhHJlElVzfw4NeguPhBDwbv
	Nfw==
X-Received: by 2002:a17:902:d4d0:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f1ba16a7b4mr11282615ad.26.1796366274817;
        Thu, 03 Dec 2026 22:37:54 -0800 (PST)
Received: from localhost.localdomain ([124.126.229.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm5673735ad.37.2026.12.03.22.37.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:37:54 -0800 (PST)
From: Fred Li <dracodingfly@gmail.com>
To: netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: Fred Li <dracodingfly@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: bpf: tcp_cubic/bbr/dctcp: congestion control not registered when BTF kfunc registration fails
Date: Fri,  4 Dec 2026 14:36:55 +0800
Message-ID: <20261204063707.52702-1-dracodingfly@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On a 6.6 kernel (x86_64), the built-in CUBIC, BBR and DCTCP congestion
control algorithms are silently not registered when
register_btf_kfunc_id_set() fails, leaving only reno available, even with
CONFIG_TCP_CONG_CUBIC=y and CONFIG_DEFAULT_TCP_CONG="cubic".

The registration path in cubictcp_register() is:


ret = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
				&tcp_cubic_kfunc_set);
if (ret < 0)
	return ret;
return tcp_register_congestion_control(&cubictcp);

In practice, the failure was register_btf_kfunc_id_set() returning
-EINVAL because the static __bpf_kfunc functions were missing from the
vmlinux BTF generated by pahole v1.17.

Before b202d8442222 ("bpf: Remove check_kfunc_call callback and old kfunc
BTF ID API", v5.17), the congestion control was registered first and the
kfunc set afterwards; that commit reversed the order and made a kfunc
registration failure fatal to the congestion control registration.

Should register_btf_kfunc_id_set() failure really be fatal here? 
Would it make sense to just warn and continue, so the congestion
control still registers? Any guidance would be appreciated.

Fred Li
