Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920627;
	b=uTdwqXV5ActH58yMysQUu4jVHi2ImJbj8xvmqxT/CpenHQLPQUZ8qjNHKK5dQbyQY6Pz
	 iLhpheEl8FNPEWJf1oezR/+beBNLj8RnkR9h/3iRkXIYbYIUYBWsk2pdNC8iXJFRaOgEO
	 8L0U+3oyX8RwyrD2lCIMMdyxJzIFueS+++KZw0kK6GkbK5zy2sMhfyvQg663KPrQqm86d
	 8c6/gr0o51rODpCC+w6TvUe9+ysjBvmhJ9GOQC2FiKKIBDY8EA0bAb8WPWyJJFTC6EwAn
	 xL4QkvSVDoNFmmLFUljGxkrgPztTs94wbZD+utmopLyMau2kQOxhzULuaZOGnpkbggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
	b=rVuzOqUiOfHlNy5BlAQ3xDhrBXMnzDvNeFQU//YOyUViTDSUeNVk/jrCZGVjwiXXfYaM
	 xOCfrTHBDHAfxxQVgUaSG43cr4REOFIVvguIzhjq9FtO7V2yetB/UK+AiE8mSZFHwMD6f
	 k05+VKehxeVT2bV/Ffrj5KkQX9o2+X9jAIbnPf3cOE5ozd/a8dmprXP7RqDMCxEacVBbe
	 WzQveI7m43KQPV1kRVmo/z4FxoldBp4WsqdBSFku1L0k+KcbWHjXy/z4o4Qw4GrAKHtSU
	 2dLrz+jmHDnbcRW/tNEkwwQeDqQvciuNUMsFbZ2145Ok1FWm/JVmOQALuWqKIEoKOyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OPm97uyg;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD46606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OPm97uyg
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cd69954c755so40444a12.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796920626; x=1797525426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
        b=OPm97uygB08C9VicNIKp6tBeTtGzgaNpxzLJHb+drpPDXLxVGtT7K4WB9A2u1nSuVY
         hiQQSuRFrb4EjWPqM2AnzbMo9fMZ5DkKCkWjtjN2hTaQsy/OfR7jTueuxHN5cSMNyeUN
         t3zbzCOTSprr5tMCrbNTRDrQfAXw7+5PUclO54g1OqXtht8PME3EDwPjL8/cCVlVbW2b
         1PAMtlPuTdXkICagEsD9waHtW78FC9axTnrMTE/8yklFqdVwTPv70y/LV0h2ahQ430K9
         SHOSYYyPdo6ytm7X+SSAB/MU3wosvVaZBCmjHJez1gxx6dM1FurUTKROtSdsQ2ARgPn1
         k71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920626; x=1797525426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
        b=shZ27BIBMwg1OnhABzPKx0s0+9T1uamf+66R/ePHE+0+Pb57IKlNoz7K0Ax96o4Giu
         TK/kopX2BrPqxF+e9VzDFzi3/MPrrKeuvBSfHlFqt6UGE1SfhO1RJRIxc686N7Yy+QhQ
         NjCnziTPp7bNhVuGX6KcozjPys3WlZY4TgBdWazpw/R04KaERZSvySsr1FNuPXNa1Eaz
         J0TcdtihFl9cb1EdnW2QlajEeKP0Zq7SAzI30nwzgw07awwExzyJQOCm9CJLDwnaIdIP
         D8+k9X+a4prV5bUFp/6Z6NF7l4lfdo8pqEY/I34w3QpwmjJQTvAkdw0ccz4flRi1rOiL
         82gg==
X-Forwarded-Encrypted: i=1; AL+hErHKfTs4MNgCT7mNKptOGR6qaqSIookeKukdTAK1t2p+DIshVvbme1p3R3yKuLVFszvKBm8sVlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmRAVkAek5h4U3Y2m3R7NRdiFANRFZGT5v7UdTiRHeHVPbE5GC
	HzWcV6aTU/XId8BmeuNAzVMieKlOgdDri4+vL3IeEIBFbKFohQxkSh1GVf7NjxLpJWmIpWIA8hi
	dEEx5dpPzAKt3wxOzpGEsGSJtkuxOdvs2WOOB
X-Gm-Gg: AZFdTZfVAhbRCC87eJxaC61foYO+7zoWWiawDVUlPrOvMJMzIhYJJqMdsBela9VlqlC
	Plbb099jqJld5JlNY/cBruUgobUDDg0zNqLz26uzx1pFMXXFHHAXKPWzYRYvOcrJBm2OR63xiMR
	hWVtz+KF/+LORvkJDoIs7Rvy0SDQF0h31bJL3Xe/xeVYgyRGlg1wWUw+1Pu5ItHK3HKovw2qt4B
	5fQF7rym77wXQ248dDEIGxQA75QZwshITlpxJ6fls4SD6tlK3ktM+kGYgAYwCnoAiUQlbCy0TNB
	FUBQGdnf9RAxWh9WN8zSmt7zpe9z2tKPcP25nk2rV6VcHokGiugAJJFxTouTR4B5xYNxmGP0v1E
	yJbvCXU5XVLxAV7BKtuBa8hpL/FMlcAeHW9kUaoo=
X-Received: by 2002:a17:90b:3c8d:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b86f102427mr6716092a91.8.1796920626078;
        Thu, 10 Dec 2026 08:37:06 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f9465d8sm911425a91.5.2026.12.10.08.37.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:37:06 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 2D6FE3401AC;
	Thu, 10 Dec 2026 08:36:35 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	idosch@nvidia.com,
	willemb@google.com,
	bharat@chelsio.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] Spread rdma_cm connections across ECMP paths
Date: Thu, 10 Dec 2026 16:36:35 +0000
Message-ID: <20261210163635.106131-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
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

v3 is posted with only the RDMA patch, for rdma-next. The IPv6 source
address fix and its selftest are dropped, since Ido will fix that in
net-next.

https://lore.kernel.org/all/20261210134729.4294-1-tmenninger@everpuredata.com/

Thanks,
Tim
