Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631496;
	b=4EsjVxXa4+6e0gbVfWaFYlcVtw4t2nz6y1SUSqskTrFfMnBhunlLRAecwZNgeYQKA9cr
	 +RFH8Gyrb7WNyjkmNgVIYABp1LU4ozOPxhYukCViD/99mYJhaCbqVq25jYxTT/0wDsZ7N
	 bXWjdrxsDCn65rqI99yIuF+n/ULdfSyDITOKIq231usPF+Mq3WFm69jEggfd401K1upZk
	 MMUriua1yVArTI3q0adsmiL4ASpofiS/vRU2b3Dt3foUJ7gc/mwNCdvtU03XNidfb67ek
	 ltXtEcLWAQ6m8nvD0a64blT0ViFmbpIGczbvNxmLIJZJQE4/9A8hyzvVR4StckWvYBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
	b=EUicDlCAznwPUPwEB8VAsBl5RzyN3QLzIkSDiFgXWP6tDnI8ydiZSEoOLdQw6vVRHnaH
	 fTt/qKHK15AxGzjmCXvpUkCeM1crgfxqzX8PqrLSEQfnD6xKWWnRdcKYI4lI0WDIle8WB
	 nBaEJL458Uen470uuX1uvdhEMDVvg47wOp6n/XJUM0vfL4Zsu7T0y6G/RKmbvMrR1Zxia
	 Ko6BzzaAEJPrNxDq6+gRuk2dExGiPiKgy3rC+mIymblcGevwxNYxkT5H86PAjMETfN+ws
	 gT/g6n5oU++WUUNZZx/prl7DfwF6XdCTBYCSXPMzXkQvcSFsWWOhy4JMgfqTxqGjtNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klGOBGGd;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45B3606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klGOBGGd
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso2094238eec.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631495; x=1799236295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
        b=klGOBGGdfYPtbyQzML55lOnPw1W0ECfwQ4sGxH+hNRBLLwKVhjUj/Ide+Sp+Uwm3w1
         DlH0/QIfgJC6c2Id/a2LG9AdXEDjrTnbQJBUBYfpOv3Okmqk3EauC2wKNu2R6zd1l52s
         kEJbvBNvURf3eecdBWc6VBNv2oL//OFpflU9v62z0xjSDCOHTyJLQuAkaJAtfyzSG1aJ
         uE+dmty/XnFt/2NeZGGtv2k2SpWXA2MJ9PCin7mtArgcIYZJ0QvXR7hKlrW7a4MHUowJ
         xKEIPEJ7hdYsOyqE+fUa1loqJ/qphPEEtwZwJSsfqgUoO63jh23RR5fpbA3nF8vcYkm+
         W0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631495; x=1799236295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
        b=w3FfMzs6mgASWNMNzSC4cDsqAe/Z9UmrFjLn6BH3gko5lbNfVFLXPYH6r4cc6EkmX0
         3hz7ZT16/5QqECtwBWND8ul5PQtKYXQAObIXLt77etU/Wni6dz9pKvumiUBQEZH4yjeT
         rcT6uFjvLsgD2DYoHrealCXJS8AQd5t+9aeJbg3O57uHMpZvUhWT0U/E4FdnFhc9U1I+
         8dhLlqKPdj/cASQwebAXqSsNqE0qnmEcIA6s8ZoGE3L92+faptfblRMWZ1ET6KV6C3m3
         ntquIU7FiFnwgUsrLHUUu1nF+8S8S88utzEJX4a372broONRAhpghJ8lSlMZ+y1g4/05
         zv1Q==
X-Forwarded-Encrypted: i=1; AL+hErEKk0F0NvHwjjrIExEcvSXfeHrxthAOMJjI4fz6hxQI+Sbb+/THnkSB975CQFhdBVgIb9BWiAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uES2aNAvx+WKKSflm0Qd16luJkM10L+7cMEaDl2e4a5+r93qm8y
	dwJJtmwuqNBERkkpXpvxLaBp8BjAy7mbefzI0POd1CBUL5yQY7ije1o=
X-Gm-Gg: AZFdTZfUU9Ph17TCQUnDzDC16pC+/QUVBUTs+5MrLFiKEjgGpSyLFhxOvdhaCAQB6Y9
	QOfM5HapJ9CoVHyg4vuhEl6He4awPa4kvo5obv9QWziByVtMJOGwRZ4+0oswr/kaBIYPQHnLIBj
	/P09FqEl2GFjwgv69Fa+3Go7VXoctYUvRdozDLGt4FYogYnUAKlRu2BTnCdy7A7LYaIFOb1W0jy
	Vsjvi76cXbTIY6uBvAoGNQEw7ZjM7u6wgdzZuFX1YYDYooSKeSJ3xAuLBAQ1O97YiI4CLREQpVF
	7tbw79eXOQwcFSu3YBYubgI8uS+IjdbCpC3/pFRCduLpVYsqH0vizXb6xEHiDjxXzesQk6SfBfn
	dz+xfA6H+sImJOrjpmi4GvP2A/nRL3zk94hFV7S/YnbKJMFiFYRhfhC4JNJDXAfuR8ZeWdbtuBh
	epb2ZIKmfeQYnQOenfx5TSJ5rXkWIDLRZAJKvOxmNgLmd4YyvOoAy74mVQxjJ0Xr4Vqoo3iYQnM
	naf7IncwPpuE8ZfB/J2ORAhT6d0k6gubW6CGqL7xF4ReNJpFB4iZ8AXBS92dPAnWJ884/Q3hsbI
	oAAvU9d0ySlkGbnqbCZ9EXVAtA28hO89wTYhvmRhD6xOsT4=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr35000958eec.7.1798631494391;
        Wed, 30 Dec 2026 03:51:34 -0800 (PST)
Received: from localhost ([2a09:bac5:3faa:11c3::1c5:155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm84036987eec.3.2026.12.30.03.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:51:33 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Philipp Weber <kernel@phwe.de>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Courtney Cavin <courtney.cavin@sonymobile.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: Don't let remote nodes change local services
Date: Wed, 30 Dec 2026 17:20:37 +0530
Message-ID: <20261230115104.41816-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229135304.454244-1-kernel@phwe.de>
References: <20261229135304.454244-1-kernel@phwe.de>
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

On Tue, Dec 29, 2026 at 02:53:01PM +0100, Philipp Weber wrote:
> Murali, if you have already started on this, please let me know.

Hi Philipp,

I haven't started on this, so please go ahead. Thanks for picking it up.

One thing: qrtr_endpoint_post() still passes the node from a NEW_SERVER
payload to qrtr_node_assign(), so a remote can still claim the local
node, and a BYE is sent for it when the endpoint goes away. With
955ca0b401da ("net: qrtr: ns: reject BYE from local sockets") that BYE
is ignored, but without it the local services are still removed. I
tested both with /dev/qrtr-tun. Ignoring the local node in
qrtr_node_assign() as well fixes it, which would help if this gets to a
stable tree without that commit.

With 955ca0b401da applied, the patch works as described here:

Tested-by: Murali Krishna <muralikrishna2444b@gmail.com>
