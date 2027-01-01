Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798836138;
	b=bB0lHvC3xHHPBI8qG8Hpp/wS4898MchezozH+aRZ9zGkuJQhGGv4cpX+Ry8zAty22sG2
	 Sohvh7G5UPTcVbWD6ByfmUvfzFUVDrUVZnrH+jGTq0BQ06iPQccTPnzKbLuBozkATGGxk
	 O/Pxv0GFU/Ra3nXBPjfMwJgzoeWIcN3ycDZIS8wCMeXLyuR+y89LkdgJRflUc0dsCkiVI
	 mqosOXOBuhAR+KAPUjpAp9giRrP4Fb8huf7rDgnYpfHcCOU+9LZDN49GtpPl7UQ3suPuw
	 CFqd/kwHsD1VrrqTqZQfZGume3I0oHf38EENR7tPKlTsxK/ejQBtepKQf9Iif642DCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
	b=kwuXyKRYwfIODRgnn+0hgKby8cJoVB1vMXH20d25C/lx9yn/zghR79gQTgwPWuckk/KO
	 Tiv3bINJlYqor77Qq0NRGOWFD9sEcNIrhKCQ3/uQHiyrXHSEapghdsWLZqA90hIz42UMZ
	 A9U1TBC9QjSI77SZOd3yBGm/QVfobmz9lkSq8uCDjsBskttVnhA8Oj32JH5zEpi1tEanY
	 tiFZPu3yNDzseIIcFHeZm/Fq9PuChuRQ/0a0WOV2KS01Ylxc0sBytjD18zG7kZibhMaub
	 qtMM9h5ghD8SxX1owY1GZLnPn/zGcbtELVAiIUJia5k1+u6gSjp0xBwrzoy+/+l25Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWqwpbDQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAF2606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 20:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EAF2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWqwpbDQ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5608ce4f308so96220281cf.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 12:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798836137; cv=none;
        d=google.com; s=arc-20260327;
        b=rAOMD38lFBkaYcEvNBYneXoMnJA5KVmnWmTJC7K62G6DGn7sQomPKY4O4EMGPFAYOZ
         fiVkMzyxcGHLLo/M8Wk+kCz7MDzMa0fA8bTxrgzAzO+XU3mkfRxe7KlbQh841xh8NuF/
         4pxtThq5dc/61jR5yZ+Bmj0kLyMIx4Mx9ayDIWuQjRXr6QTCi7duVTR2nqHODEUj42mG
         uEn80f71gcj+feKzTujuAaF8vdDgiQDvbkp4Y0zKneAFTM/uqOL9KyCLCXQQD6wv5CXc
         5cD9c9OaHP6qbWzLq+JHWU02zEvLixoUYPdLbE/R+muFJhuXKiyZmK1OKYxru5HPurkz
         VfmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        fh=9wC9RYtHf3eh+h136Ji65qougFY1cpUvKAkiKxcZuow=;
        b=jc1iNAkHPXX/P6tvtsZSPEuug0hwOLejVirE3n3ENruRvA6/rDjXSQMPz2A9x8CM1V
         8S9OoBNzUcwI/jI3+O0BNJTXgFgAdsCK1hT/5/hEvGGd4Dzhg5qzEoUETi7wU549qc4Z
         0d+u09CBCfxyDk6HS2a/4BeuUdiZ5id2AOriYafbTnrWERuxVGEZtpf3uFyTevnwtohY
         cZUI+PQpwVLUlAeNawvnNjmOsZmpO+Th08F6stZpGtGTZGNnH4z8rQmEOmStVo2mmAp8
         yOTylpmLIY8ABleHHJX0fadpTuWeiKahw+mSzTM4dRpO8eOa9YfyNmjUIuPr/PZSE0hA
         eDfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798836137; x=1799440937; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        b=BWqwpbDQoS2mbwlamh+7NEQ32wYIHzIKXIaJmq9iQJNFSgx3ltPsUSUmPFvZwd0x8x
         oIdtBuZNrCGK79yiugsdBhGKFf2lI0sFUsF2ID4akHCaGVoQTH916C/xBvJhcIs7pzAf
         cqIiC1GrReFEqru/38bUHisYi/750552pwNUQDfvFkWWWXHj+EeTcSTmpdliANt4uIDN
         zDIlbJk2wtkEGq6lBzo3BmsOSbhQa0b24b5VQQhVcVJdgMDUOW4CvWPfLJ/MygnUp20R
         wldaAy92Q+hZRNHdmYX6uhxed1A5xUisCjx0o5MdpZQjyemoB+749bquG+aFgcL4O2rq
         nijw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836137; x=1799440937;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        b=J1eBcbvME+iLXe1fS16rvuT9aSR4+jCh5qaRbdGW2ZjoEzZDiY0bHdnb1XV+R+L+My
         XHArME5Ee7i6ZhR8Zihvn8JuvoV3V+1swPsP2j/oQ2VLMq9DGXw/NPcobp6UuuDkDSgl
         J9WjHKTIApZQKDqelCo0IYWh6CGUyexZylM1SyUx6J7W4HQ9L+b3SMF58WCWSPn4xQJX
         xi3EC5kuWMVOaCHMxLeGhJysX86KtHDMQ8achHj9T3mvR4iBfLH5TqsGD5iVbqiO48wm
         FqMaq6/CWrr4cMvUhNhfw2xPheMqJZA42fXe2CIZZ1BPFfJjNBAeSCkpY75Saer0VAe1
         3lwQ==
X-Forwarded-Encrypted: i=1; AL+hErG9xBbKTfBDowslLPtioQBmWrHMui+L7fF4lR3ue2akNsPORlxALvD1DGyo4BNLHtPazS99+fw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUZUOu3qoe+drjE10BJeB2p5CbRlGRmRom2JOfDuWYUIg6gdWw
	5l9COnlUoG9G94+nCYEsQndLEJ2X7krVE/jeL1REeM1D+TQzArEViWTSQIlsuVA6Tt95cPZLWoo
	PljeHLkfKk3Z8Axqa0JgwM2zMX3/jc4o=
X-Gm-Gg: AZFdTZfC278qPhLhlcL5qmqBceJOcamha71LA0+fClwP+WRUrE1f1Oo2p7ll9IsNTL5
	hvhf4GgzDV5HBNl6uSfBtLTfiJsRfsHgrcLcCKWtGPd+LAUTbsXTl65IoHp3BGNuEjP8FPPS3O+
	hkACvHD8ZkBf19XUcV19izbpfK6uGO4+I7Ixqp1tOKsdDF4qWdgH0viie+Sj6t3+4L0LcKtRmtQ
	4LyHpnbcusESEYPHxRx3UPkZ2A9glbK5k3G2UeO49xCCtjYYmcbTEzVduK9xaEJSfFfJJvrxsdj
	T7xE8u1Hps5p/td1dmSpe/yE9yrtmRLhfJqfXcYNibWnTyA7/Qo0930iLbzsqyR0kX5U70x3dL7
	3Yps66yrRYB9puHvuHY8mNMGZl2UjsCAlqo8sL73gXTu92Gc3Gldlr//QH3g=
X-Received: by 2002:ac8:5716:0:b0:560:2320:8ab2 with SMTP id
 d75a77b69052e-5608f3d4b67mr541338741cf.1.1798836137416; Fri, 01 Jan 2027
 12:42:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231193341.8077-1-gargarnav2007@gmail.com> <sashiko-outbox-294977@kernel.org>
In-Reply-To: <sashiko-outbox-294977@kernel.org>
From: Arnav Garg <gargarnav2007@gmail.com>
Date: Sat, 2 Jan 2027 02:12:06 +0530
X-Gm-Features: Aa3M54qSmdob-UKdHXi6VshjcG0MVqqFpptfi2Q1vBLDMH0id6qsFXsBBXeCpe4
Message-ID: <CADNP_kr1nAW-jTTQKS_x2jnGiLKMrCC0iYh7NwxT+xeNKy=pmA@mail.gmail.com>
Subject: Re: [PATCH net v2] vsock: drop the transport of a failed connect() in listen()
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, linux-hyperv@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>, netdev@vger.kernel.org, 
	sgarzare@osdev.it, bobbyeshleman@meta.com, Michal Luczaj <mhal@rbox.co>
Content-Type: text/plain; charset="UTF-8"

> Should vsock_deassign_transport(vsk) be called after the vsock_addr_bound()
> check so that a failing listen() does not tear down vsk->transport?

True, but I think it's harmless. An unbound socket only loses the
transport left over from the failed connect(), and the next connect()
assigns one again.

Moving it below the check would fix the bug just as well, since an unbound
socket never gets to TCP_LISTEN. I don't mind either way. Stefano, Michal,
do you want a v3 for that?

Thanks,
Arnav
