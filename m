Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315664;
	b=kBn1wE7XiVZl8hq2jOi+lKiDhgDPVMllIoCf+Y7FBXVq7v2gTD5+bmdtSSo7Bu0IcWD1
	 hORZNpp0PRAUFVyz9RlZpYvicJBlkbWU32acruIBpHUNUkUtTTuU2vCQVAujtsmCpU4u5
	 SCNsYXjqZHgrOl6tXcy9VmNOS1UD/VQaNQV0XT7npClKt8MZEXbbOlbCgZxzA9MSAG4YQ
	 dvZyH6cTVY1HY7RMlHimjNBq8DpMViaxoqFnXVgtOQ3DiLkEnOk5NWIjk88gQtj4Vhn1P
	 HMWKIW8rZRDDTfs9oxeI7LVWae8OxF6Sluo9F+bAXhfHLugh0Q2R+WoMWqKFxb1g4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
	b=rulBhm1HY5Z0WlfQ6p8h1BlNZl0/y+EfGVus+ZY972NE9TR03zY5EGWHL9V8tLbA2pk/
	 /pFrPtXeMzBlrwX2p7t2z9XcKQRBv1640KtVyU5W+v7WLM5C6vMvu86Ie//DH+5IbKK+a
	 r1goL1z2b6q/VTfhM/q4EWozYP+vP6o+Ha98/MmjacV+xEwdZlma+4XwHfoWoDmVgLqZF
	 tO1OmvnIurtLhihkMIJPzaamOLXyTk+m4SIzsaeQFwvzHEgBENInilc2djwicCk7umnAs
	 LViozC784K1ZMOXEKJw8PjXaKwGrQUhnuFsS35m4wgxAnjTAf/35InCiw56fJTuhwrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY1SzC81;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D39E606A338
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D39E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY1SzC81
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so8188924c88.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 08:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315663; x=1796920463; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
        b=vY1SzC81tlZ//9jzAYXg6QEUdE8MtOl3o+x6XCUdtl4cBZxd/JDb2NVtAk3e4y3W4z
         6VOS6Q8BPSULpkT2Vx10LwJttN5PDTGrKTyjitkmRo9RBVKk5ncQh1dBPXZgSVkHfUh5
         fZ2voDqTYkInMuRE2/v4nOOnbsNqcStCUxT7hF70ZC64KhD6BGKZDsJFdnuwW6POeQ1o
         NDqWcFcv5Run+2Ryp5RG97ULAWgEWLD+h8swQwkBjsLBNofKxofzKcPytsTaDgHUxl1H
         nA0cxMfGSfpsJpVj5KvfLGSscXMEkqaNlqiXjKf7PBxb0oQ9s/+kYom0vDOo/FXLnAxF
         z29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315663; x=1796920463;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
        b=Kpe+EpnVDQs9Sulony+EKCOd/dLhZ2fjRXKJ+2chMPzxgVnjT/kgqVL+Yne70F5Ar8
         fWvNCocF1b5hby1LbWdlH+SgQY4WDEvcM/0a/6HH4dGEhmmzr6zTC0xX7jGTsOoEqWHY
         4/xZVQRw4RY23qBqMz7WrVex1OfW/uIVWChse1DHywij6f0oKy1C9BhPHuSwFR7JeacT
         Ayr2cf0Uqy/oFSppqhayHN3Z3URq0k4TFlY8XE5/Fq72eV4LTOifs+uwy/dQZnXzTCzX
         3qmY3TOuO+gj2B1zDtD1mkTTD1zIZH6LcxlPF0DZUCCHQOa93MCPAZ/iwBj/aH7WRkvy
         uMvA==
X-Forwarded-Encrypted: i=1; AL+hErHnsuKxJpUid6rew94Ms30UVgP8i2X7st4a506o11tgAElt6R4+40AwSz0JNoCHwMjVld7EL7w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9NPg+ghwnFyRkTsGurF+KjncItn9dpsF0XKSRGEzy+RfiB7A7
	7C91L3CgveoEOT/nXzVHWZJzZ37GgpaUmmU3D5D2V9O/wcyEb6uUVay0
X-Gm-Gg: AZFdTZdbUGMahN6IUgFI8AjNhYGYQaEj+cAii5udJjZuIU2GXFhuD9eL0iDaM+ljlJH
	rQ0w6JTxNQjUW3JR250zbsaR/hsaDilDPVk9d7e04r9XXXV50a1yMpGSlqK4lEgVZPAlvJ/DHk1
	42vP/abcLaL3zDjBkDbVyc6trgQ4iHXWOMJ/kw8tUK2rCMiXygbL9Xd+keacioyAI8I2bczlDfP
	Y8HrENBKWmkQ07Hg9altrU+FuiwyKGO1nG7q8M1pQtsO22KH+q4aGXr+bGWoR1DNub9CkdBU8lL
	CiR8slYtEJxx05Ou9lDzV8BAy8y0Q+6B91WYZdHYZSGYNkpEvlpbOW29DLU+6ryf1ekb+KO3zto
	CjbCNtYGMk79MoAeEr0qx1QFzVUEMkvyrd6HeSELgqfe/C4Z3WBowVU+11WxBNEOLcfWOYmYbjT
	Y/OBXEedscEEP1woosrpvgVhalCnNBCx8YOhVmm/b/0PVZ6qXgnDTChPlmo9MnQB1WyWx+iTNrh
	cmW+yq3OW5THkKEz/E2vPqrT3RS0AfICVKMHrEwbAIyYAZ6fkHZ4JcGj0+3/8JKdTOQIi/v34pe
	5D130qIKLMjeR/92
X-Received: by 2002:a05:7022:3a8c:b0:1b5:3490:d715 with SMTP id a92af1059eb24-1b55691e0camr42514959c88.34.1796315663131;
        Thu, 03 Dec 2026 08:34:23 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm95469607c88.11.2026.12.03.08.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:34:22 -0800 (PST)
Date: Thu, 03 Dec 2026 08:34:22 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Rustam Mustafin <rmustafin@cloudlinux.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Christian Hopps <chopps@labn.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
In-Reply-To: <20261127142550.66326-1-rmustafin@cloudlinux.com>
References: <20261127142550.66326-1-rmustafin@cloudlinux.com>
Message-ID: <179607493115.673138.3309220324418518327@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Nov 27, 2026 at 09:25:50PM +0700, Rustam Mustafin wrote:
> iptfs_is_too_big() calls xfrm_local_error() when its sk argument is set,
> but xfrm_local_error() reports to skb->sk and dereferences it.

I hit the same oops independently and sent it to Steffen and Herbert
privately on 2026-11-18, with a patch that checked skb->sk in
xfrm_local_error() instead. My reproducer, an unowned skb on an IP-TFS
SA with dont-frag, oopses in xfrm_local_error() on v7.4-rc5 and runs
clean with this patch, so please take this one rather than mine.

Tested-by: Kyuwon Cho <kyuwoncho18@gmail.com>
