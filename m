Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093047;
	b=NlDH/PEgewB5PFBEfKtu3tq/nG/NRpkpNjGdynK1HWwSKOQLXN4u6e8jz3Y0jGQM3YbJ
	 AmhQ+YxTEvsNFCqm79uDVFgtf/fB/mLZ5HZtmifZO1yxqiTU2VMIyktF80oPl5dGQaGM8
	 fl8wQm9lClkYvfnVP398yn5hMHGEAM6irmvN4uMlZLfpwunjBHSO7MwbTD/V3Rd9TJEmS
	 tVq+Ag95OKhD54e6CuCeRlg9smg1wxqxUU8N3cEv6KnPmGMesOlCfQiiXpOxUiEDeVM9I
	 fWgAcx4LjFDQH12BhFRemq/5tqemnrrAKF6NljXIzpNsW4JiCWRGMhsJYnpVa/Q3X6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XIOZLaLCDQfLXAOoI1+4/ZVCoi0B0zW+BHEyeqrodfg=;
	b=1LYiEeF4//6ZTnDhaMUKrlgWYSD3RLnIm+wdtK1aHzxETCbTDIYAcGZVbsCgiYv4Dy7h
	 xWQdRGm0r7ZiYyxPS6/yjBygiamH3ooDQJHHClZ3Rxq7ykhZl5mpEsM2mPa6KU5donOny
	 +c2DMO1vPGpQL1cnPYi7IxsbLsxVHOJi3vuvGS4wOnTDh7Mp07KaeuuCjW/cIn5am+405
	 5HQb/zqDcr+9igzl31bO+/cn3F7CDv8TYEKhSwnQxW7pJFhyyz89hVe3Ef8PdCVAwt5fc
	 LHoE8HZJW3u1+qd4lHm5BjZ7kM93liN4+bF4kiaQoXBG2WpPshC7jdf5p/fvw93Ey1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ciVUCh7C;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1A6606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ciVUCh7C
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55e785b41fso170538666b.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093045; x=1797697845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XIOZLaLCDQfLXAOoI1+4/ZVCoi0B0zW+BHEyeqrodfg=;
        b=ciVUCh7CknfDUz1TjPdZCREtB1TMJ5fsmlihieRUaLzxKzKZgpa4ZEjxWW9LpodX2H
         11HOO98yMhcza/311GfNmb1mqNLESqOL9l4UFeDkhMUMBvYm5c6JBQKQKICGPrV85Vqf
         U0uK0VU7/Z2JenUQi1ZXJSpb5nIWNKRzyS3qw67GOjtyqTxNKtInzixDSyqxvkeByZJF
         9LEBIuhpJ1et7kD5NoHYrAhT/k0MdRm7sb80Elb05WdFVD3FTH/wv6dWcLSZPBlxoM+Q
         bdghNCIr+LnKMdmkQJriyyBZOOWj4UjdDrFfhn+caeR7JHbZPhDHJauYc1b1s061SNR+
         STxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093045; x=1797697845;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XIOZLaLCDQfLXAOoI1+4/ZVCoi0B0zW+BHEyeqrodfg=;
        b=iXIrWNiYlqkvskg9YikHz/mUiJLqeeD9YlpOvytFF7G5AKDSe9wY15uISRwZuMJ93f
         XcWpWlWerDJEMwJBwPNoqnoZsKVBxcFqZf/0UPM7kB1NggW9dWWMgDi80tjthAijNIRk
         VKGjVl8VAuXLWmDer9SUR7QNxU+ic5DX77C5PRLsTX8CRWS85R9nxUsR2yNUPWUhOg6T
         uRBoetfxCZ/9sNIu0ywyxrmmozdTs1XqptifubOCU7BzhhxzwelCJmFQa0rlLJnmmhZ/
         0zXwGx+TQzEfIle1l3gAf+PF0FCbk9836TYvB3hNjENkBbJsofacLVWkz9O248iAXLBU
         Vlmw==
X-Forwarded-Encrypted: i=1; AL+hErFFauniTbG2HYeDWFkyLbtDmCDudJ9QNPwh/K3mv/63v384Dd5dwH4fmGZr+bF5qNHnfhx1C9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7hAjv4eKTY/Rdlj0O6FIn6kXtMBZcKKJy66GlruQOJwoO88CU
	vKRQtzM4srbc25wg+06ODj0AMO1XDEPK5aMeLPjL3QgwK67n1dQ3Q5YEu9ONzXp2ng==
X-Gm-Gg: AZFdTZfnngikX0h0MTid0uzVxx2GaioRxOgmJAPmTeXt3hMYK5FtTdZSnfkl1fxT474
	LOPeFYVcfJK7T/fMdIUhDt9vp+A79mwfufQ4toBfzsw2HgG9yOMFw07h4yyPaFevTrWObH4tc1e
	M+dqULcijDeoPZ/wunppPJn/Jq7pg66ZktBBZ4ZIPjLBoQzwtVY5jxsRui6+QSje0wzSWZGNYTB
	Rlebg0sSe329qF/3v3DJdrG9Kp2ugn3MV0hPAHIayp3d2sq907FNYxhA5jAnksN3PJ+CcW5EdfR
	LC/FynvAC/Maqn4E0S3JycFy6tsMf9xGOOosUUrHQKBs5zbS+AQbwNWZf82KHAbZ4nM+Ejwo1Qg
	A0H1T6K4l2He4blPCL2l8CxiBETZVzftm5gjjPXnqZRwJNlKgrgNDUiHbA8t1tTxb4Scx6PVHs4
	aXmlnsR8nVQlVS+igVD895fXCzKqpttfVKQVsuHK5EO30pRzgkY2Ei/1v+fjFSzRvcBLjC7ZxLH
	ulCQEuIKOfBAbJgXmTjtZpt0+2v+ybSAPdqp9gU/mi2eM/8IfOoajtU24cRDC0/CkvgAoARXf4G
	4tK0QA6oxloLzEKOq0Yemp7un3AmkaDyzr8zQz9ulHUNKYcKXZLcNpIKr2EMa1N0O3B1ARi5M7U
	x/zGWnqRRblk+5NmB6Y36qlPGJ8f4wDliL3SirYiEloO68rqfPf8gx37+DW0CRI/zm6HWfZgFwF
	2VEj4WH/KzodGaRqxbIFQYW0DeX6PkWSXc4EAH4zV8neW5orqKtDoUCSckkvt7oV7yO+2fR8Ob6
	F90QcCfvbOrriKOsgAD15DzWD2CJ0qisOgfis+9kONJ08fYhbbodT/juUWDq3jjY9Ixbtx4aoqT
	YlGDQEKRvIM=
X-Received: by 2002:a17:906:7308:b0:c55:9141:f083 with SMTP id a640c23a62f3a-c55edb2adf2mr128566566b.29.1797093045239;
        Sat, 12 Dec 2026 08:30:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09509d0sm203696966b.22.2026.12.12.08.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:30:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	cratiu@nvidia.com,
	ilant@mellanox.com,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:30:43 +0100
Message-ID: <20261212163043.3651261-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179678566882.3148.4137738007858492267@kernel.org>
References: <20261206230503.627379-1-julius@bairaktaris.de> <179678566882.3148.4137738007858492267@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 03:07:48 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does skb_transport_offset() always point at the TCP header here?

No, a forwarded IPv6 packet with a Destination Options header has it
at that header. That is not specific to BEET: the non-encapsulated
branch of qdisc_pkt_len_segs_init() reads skb_transport_offset() too.
A QEMU guest forwarding TCP with an 8-byte Destination Options header
between two veth pairs, with no xfrm state at all, drops 237 GSO
packets as SKB_DROP_REASON_SKB_BAD_GSO on the router's egress.

> Would an offset that always points at L4 work better here? For example,
> skb_checksum_start_offset() for CHECKSUM_PARTIAL GSO skbs, or the offset
> past the extension headers.

In BEET alone it would leave tunnel mode and plain forwarding with the
same misread. This patch gives BEET the offset that transport and
tunnel mode already save; the extension header case belongs where the
forwarded IPv6 transport header is set or read.

v2, now for ipsec-next, names 7fb4c1967011 in the message:
https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

pw-bot: cr

Julius
