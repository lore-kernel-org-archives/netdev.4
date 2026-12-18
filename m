Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610651;
	b=kAMKbAaZ2fory1H9+OgD2KxdsweNdOqkKAkL0IQb/OZsUJnsxFrIyRzWmkiaTgYxIw2S
	 xXeljYzP7AwarTBQ/TrveG11/4c8su0Wawp3/l5dQ1zwT7IF2L2Z1Dr3t74oOHaXY5x56
	 2qycRe7wtGG0Frch3Vx62oz3h8tWgfZrsDkifyrz3YG4T9B0zulPckDsDQoNpMRkROpFP
	 KMUN9ZnFDyupJwrCZ9XWsRIlu5xjcnFzBBdW0fm8pJQYqPE+OezLmIa/2rN6Yr4HF69kI
	 m0YD4KZAn/ZGB3Jv8O5rHarB4kc35lmwfJrR3+2uD3Vyh7lrqtsi6r7iy/Xet3SRjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610651;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=FFMvu1numGnjaNyNyFcB3JjiJ4pw9d39oSFnlgc7aHA=;
	b=ZVhZ7y90z7sSWlEdAb9gkt8QC0LUBEBF9GY0TWrFXgktXFJ1jtnE6CSckeXqDeo/D/kw
	 ixUqp44OYcWHvq0hznjCpRj7e+HefJ4TDRUI1W8dHjwePoycJzNdxbxt7ShlFaql+OGzk
	 pzFjRLahZKyOaa/1Fln2b9IH+hlQTIzn/PAaXHe731UpCi7i+zTB27guFP6Fg9c1SQE4V
	 h4vGjPD7RvN5Yp6AynoFqkdJhE2vZhqdvGi4JKrJaMlDBJLvRggAmFLip3ZVaqCK7mlh9
	 elLZOsnvbqFbdCoynGgn1NC6jlocCQjuhP6Ib4qRJWdZ5rCglGJHm2AuWVTWzn6pukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=SHStXyMZ;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873CB606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=SHStXyMZ
DKIM2-Signature:  i=1; m=1; t=1797610648;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:s3v7pc/q7juw1U0KlKJe77YX0wtZ
   xNxUej+cYZFT1AkA7Liuiin6oOPBEWELCaMf/0nqMu+GqgNfIFrp3XrVfGg1SC/oA1g5OJQSncv
   73HXKZyD7F4YYaQTZxUCuhLSMX4TxYTRaELbeoEiy/ku83tEmKMVvXDMb9qjDk1CbpG5pz1Wm3s
   /6ct8p6cdCosjbT0tt7ogvIT8p3HuWWIAi5t0As7hsHbN+5m2HQ5xQPRp68ciAqUrnIyrZzDr5n
   MgtnXvn9iD4caFNM8+o+MZdOC6++oeb6P40WSiN4bNJRPMrd+n0edMlwNmAvEpogKuBG3VKedSA
   UqnlGTNifaBj7w==;
Message-Instance:  m=1;
 h=sha256:
   PfHRjOYf+sZ7D6hsOgaaFUoLYKHb+KBl61ZKQeq0/5Q=:
   FFMvu1numGnjaNyNyFcB3JjiJ4pw9d39oSFnlgc7aHA=,
  sha512:
   rnfzcclXnBYnolsTckEmvX9kG/OERemFJuKSkApAZGJJPeqhbYT0GATzoiIo45IyGxTgNwwn5H7l2PvgUFpKtQ==:
   VV4Rsm2Jn/qOPgEwgTmEW2qp24rNMIcNqx3avMha3w+ixMpe7UAjxIlP6PdihVLql4OxXQLKk1eNLOTHbh3GvA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797610635; x=1798215435; i=wahrenst@gmx.net;
	bh=FFMvu1numGnjaNyNyFcB3JjiJ4pw9d39oSFnlgc7aHA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=SHStXyMZdZd4cOvd37TSwpAS31HgjPFUwxA2FBucgiHhfc8M7kKKnkTxiIq7u5zh
	 Q9YockeyxNob5c1s5E/0z+a3T6RBHc70o0V/xHGr79M65Vc1j7Zp+08JzSx9KB7Yd
	 M8HYJO8ypbCC1lAELV1zTsuEzaM7y6h5q8Quusm/dKu20NJ+6Dfvt5DEuw4SUFpLN
	 jZIvSvbAnyLgm/ZWXYXqd8aL0fqALoWrn4OT0a6DvXasdFY7SU8T9VAe21fCaiBvK
	 NOOX48n9zkqMGqa/Zjk8LzTKhNZvAF0HM2Zms3YpUDV9npYlFT8Qd1SONm8jyqJfM
	 wFvMwP9M0cKjNgfcvw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MdNY2-1yDvOV0VCS-00j24O; Fri, 18
 Dec 2026 17:17:15 +0100
Message-ID: <90e050b4-70eb-4730-950c-a8bd221344c0@gmx.net>
Date: Fri, 18 Dec 2026 17:17:12 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] qca_spi: omit unnecessary memset of netdev
 private data
To: Tobias Klauser <tklauser@distanz.ch>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
References: <20261217103917.17513-1-tklauser@distanz.ch>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261217103917.17513-1-tklauser@distanz.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:OccoLUo+cZUHJvRasjY8wHggsfc2Vq6JfOHJ1h0rs1ytuAQET7X
 F+8Kxl/rQCuNqiRXwHxCKUr3bv/aUbjd2oFuBiElG/qEcpdnbfaahjMVVcR8iy5M5OSj/VG
 HAzgR3ZVfHio5DAYoXdJ8KFI6DD+WkYq/hIsW1SGu76Dyr0B0J0r062kcppv8WykVb2KGcR
 CGQxtxuecklT7EhNmTLVw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:cRxqjnnC9LU=;DTiyWRLQTJ4r18oJIYMHYKu37MU
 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

Am 17.12.26 um 11:39 schrieb Tobias Klauser:
> alloc_etherdev() zeroes the netdev private data before
> qcaspi_netdev_setup(). This includes the embedded qca->txr, so both
> memset() calls are redundant
>
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>

Thanks
