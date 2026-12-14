Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225734;
	b=IOFaspRfpv35Dakrff3ep8ZCnmeKdfVZrVduyGk2cu7ycAFetsYngY4BDqN1XeD2wdnW
	 cwgjFIUVcQcVmCQU3HT4JcX42O7sgOukisMUqvivbC3Ms1Z2d6cVV2bgr+llO80O62UnD
	 iSnCy4MQeWp1sE4MCplR5ohyzGw7pHZpvnCSZTtGeTNANUlzN+Iyr1b6ltoBXFSUJFYOL
	 yuQrJEINFR5defcQF7R8gW0h/x8PrpZqaFQTVS30Jj3VMgbLpxO0Hw3RIvguBp9xwbvYQ
	 fDEFPh0U6S/gJhm9GMOmvDMHny3tK3a2smqYR42FsMYpV1fgHwonGYnSUvMZo6fuVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QfMDj3UYSvjOHq+I/RWm+oXsfSYwFiLAKYyqV0HyELM=;
	b=3Vf5ghx5j6jr8a6VQwIuQ5YrPBP2d9Ysn+o6njvUOEQkhG+roMVpYp77/NipY8QUjhhB
	 +FkVV13gqOoRw5OT20MAzGiYqNLDSi6W2Dwe5Y9TGT7SvmjdneFvZB0CLSaFNlbZsT0/H
	 VJHtqNhXQc+XM/U0/+xeH0nTN5cUSR/qh0RaJspTAOGHrNMRTMzhjqEQOZ43rJPInUw9q
	 C2FUAfY+HprAERGkwVBrzZlGjs86X03T2iznH0bk8yRXKbUQ1+ROS1u+NR2alL7ui7S0s
	 wRYP7y7fW3RNrxQkqx7LYC5JjMl7Zxv3e6CAcyocFRkQ5NiNdAL+gDOrw8gF02kbuqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPtEVrTg;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18370606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18370606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPtEVrTg
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1403464b3a.3
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797225733; x=1797830533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QfMDj3UYSvjOHq+I/RWm+oXsfSYwFiLAKYyqV0HyELM=;
        b=oPtEVrTgoZYqTcDzY7QQaw6/n0J5wm1kqvyr9MA5w2B+2b5n2BsMeaBqm518+Vf3Xv
         U0CU6dRW9mHqNaJ8Swp/pi/OxeMSvInmYnUsm+zw+5JVEyof1CJeCP9EjtHHzXWR1YAH
         THCfDwdYZi34GlIw/3+wrrSySEvoILnVrhh3xGAceLVQi/zl7YJgIZ5H/mqrxJYcLdoP
         1ewHFkexV7vdOzqkJ3JBC3v1FeqCxPbacX4bpgBEtgtWOY2yeuj9hfTA3j9+8Z4v1ayB
         NTBsdLLi3PovkRrq1l5qZ4MPXxzQ0UuT22v/HMQJ7eX9J1wHtUqLEaudEVXGpedHrEPS
         SeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225733; x=1797830533;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QfMDj3UYSvjOHq+I/RWm+oXsfSYwFiLAKYyqV0HyELM=;
        b=0Txg/HLgIEBxglXYbBnA+g+urLTESAmqanZjBsIntgJqWWIgSxRAQb7uKNnJetXTSv
         z2UC2fJMQQ58FW7VMsPK+F7rr9MYSinaXV0HFKfYonmVdR4BKyGQuKSPXlxmpF4ZZ2bn
         +RajV5tDDr1hFZTrSIxDerA7a5TBMM8pg6Pk2FDjGldLkoQQrhRf+g73Rf2mfNFGoyPC
         0woqTqu97NlFLSRnFxwY1oILkksR6LhZs56gkIM/t5AD9HgRB+brCoWPB4nxy1BZkoKZ
         fG3Vs7A68J3SBDcw+UtEuk1c24ggjhIPg28j5OFKn1XQBFE64b2A9qVfb+NVRoNnzZyZ
         W79Q==
X-Gm-Message-State: AB4q+uEZVB38z2HF/LuOWbl0vA2+Jq0o8jbw8mlfFUyxWS5H8tYQGTPV
	kbZ/v0y4d1o00CUbMlmPIlBCPx4rBbklEBr1gYO7d4MRfd01fkcDxVks
X-Gm-Gg: AZFdTZf32cjwxuuSxX2XuZSxarbBMHHLB4FwGQ7uRFYGthPAF187uZLtEQ1ISJorWMf
	ahnI+U5U58g/9S85qitod6zZ8p9JPeeBcy5AwOcMRKzoIgndDwBYguPwr9ecXf4WRGnOYRq8rF1
	79PQSwX93O4tx2ge8ZlIlnN3hO/E7JN4Whee5kVY7NvHlPvDHN1fjNI+Drw5d97eRufnB0SaBNp
	0FfW5KkX6Ww8a9I6lZDnQ1+CYE0SL33DoOtf5RXmtJHOAPkF+W7AfUtvOPZimkjWdZAR7468dI/
	625OZFnymrjDEQzedlPXKKCrVKlPuaTDXpa6Fxz0ew1xqWJTYf9uKhC8R1VjQwdUt6FmirXOXIk
	7xujxgP1fJ112QXubMFE9c9yMW8utdsMmZ7QkxvkImqrYvr0vr9KfqjsJLNqLxP4MPwyViRiouD
	jAWhI58ysJWlpHwO6KrtqRqPwsPt1JGvjRb/TNAMAethNG0rV2Sj0xZICwu6gKDF88wE1cDLKgr
	vEFmQSBBC+MAevtgyiby6HJaPwnCouXC/tIBO8a7eMOa4CGwq0/gpn+Ea0vjUWEsvRDG1GRQJFm
	FpPAsObaPhwaEOYCXH/EhZTaC+LOmeKAB1BzDV8NW7tahaGw2w89TwUHT7vb0+GM2j2Bcb9Bt7Z
	NEk3P5c1jrw7Nqds=
X-Received: by 2002:a17:90b:2d4b:b0:3b8:d698:3d42 with SMTP id 98e67ed59e1d1-3b8e04295bcmr4275103a91.9.1797225733315;
        Sun, 13 Dec 2026 21:22:13 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm11176452a91.11.2026.12.13.21.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:22:12 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	sam@mendozajonas.com,
	fercerpav@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	xuyq21@lenovo.com,
	lvsr1@lenovo.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net 1/1] net/ncsi: hold the command skb across the response timer
Date: Mon, 14 Dec 2026 13:21:04 +0800
Message-ID: <20261214052201.3512329-1-xuyuqiabc@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179722352943.3136.13202794743542277558@kernel.org>
References: <20261210042756.3044177-1-xuyuqiabc@gmail.com> <20261210042803.3044594-1-xuyuqiabc@gmail.com> <179722352943.3136.13202794743542277558@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 04:45:29AM +0000, netdev-bot+sashiko@kernel.org wrote:
> The local skb_get() keeps the skb object alive, but it does not protect
> nr itself.

Thank you for pointing this out. You're right. I focused on keeping
the skb alive and overlooked the transmit error path. If dev_queue_xmit()
fails, ncsi_xmit_cmd() still calls ncsi_free_request(nr).

I'm sorry for the misleading statement in the commit message. I'll
rework the error path in v2 and explain who owns the request after the
timer is armed.

Thanks for the careful review,
Yuqi

pw-bot: cr
