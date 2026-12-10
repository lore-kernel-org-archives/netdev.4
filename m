Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936212;
	b=MkESQ13ZjVz0z7pEyjz2GxrUeNgPSXuECf7zmGxeefn/ABPrEmD9x7Hf3Bb3R2JKbWJJ
	 M0kODIyX/CK7FAn/k/2vFXQRjvCeS8q8ebGd5ChdsCZr0svjFyZtq6HP9/WLHLJfsigVr
	 1D8zkhODzQ3ldTylcutIDDfh/Q1Zwm0tyO3NG6MJ8W/8anAcGmahgCJ0U2FyJ95svK99s
	 l9r7bx2TmCPOp6Tm8V3s/lC9hzd0rWAXxz5Jqqiuz3bCjtvT0vMfvgjP3ugHJHvqeWR8v
	 S3WMqCviI+f4dSGAh+iBpmwhYmUiiluIwYf4LcR0ce6nArkzWCn4infsUqmIL0VzAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936212;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+7anX/YiAI8yuB6A3ChM1/8Z7i/A+WA7Cpkd1Rb1vG0=;
	b=dhy6jokNEAGeA3J5qLzVzwfY1Qc3xst0AVguUHC5k+/mD0LkVG4pRC0m3ouIGJEMfUQt
	 ZuFhmU0gtGw+EiotUPRbhp7u4eXKEAb+0cxI4sJtuduXyIKhbHk2Vo1s+3KVInQVQEApR
	 x5cPiHTvHTGcHYp0E4LIUiD5sQi6kb+pFT7Lh2gZTfHdVouvcdoVgRMQgZNTHL8lw3sY8
	 l1bcQLG1KWtI4950k2p/JZ9/tAOf9aJjz4di0hcjofwO7npVIXCTOJizNXYLOsmWN15kb
	 QG187Qd/IfRZSoGpn8s8EEejuyeU/i4BxPtsepBDNEWoX6irU8HfimgX9X5Q02rM38g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QTjO7VQz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="w+AgPLq/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA468606A330
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA468606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QTjO7VQz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=w+AgPLq/
Date: Thu, 10 Dec 2026 21:56:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796936209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+7anX/YiAI8yuB6A3ChM1/8Z7i/A+WA7Cpkd1Rb1vG0=;
	b=QTjO7VQzkYAO3aTQ/lJ9zB8YkA45OUkuv5Y7Nsc1cCdaQXvBrkyAKaMbIiylAzenstRKYN
	MCfAl1rqGc57Dx3JddmxewXp6UZYq+CE63ireY/ruSMQ79MHFqObIP/WP4sMhjCHDSr6Ob
	ajMlhBx7ipAW2md+xy/ij/SdWkwUtw8WYtEswaQJUBpxRnRdf8GrrgDX5DtYTxW3Xefxbv
	Rk4KbQDKD1rTmGWi3CFASl1ifHMekHf2o6jyPDlITqT3Qx80ZCf3bj8aW0aPkIzT8VJOb1
	letG/CScck7Ztec5vjBvspUcVr1PFiyimoxVkwnWD0xnNkFppmKAH23V8IBVRQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796936209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+7anX/YiAI8yuB6A3ChM1/8Z7i/A+WA7Cpkd1Rb1vG0=;
	b=w+AgPLq/kQcS+FzErNsceljgUPuUPFspmZlCY0BipS/9dMt3xpHR8J/20ulXkw85hresL2
	00GuFaTk3FKQ46DA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	j-rameshbabu@ti.com, andrew+netdev@lunn.ch, danishanwar@ti.com,
	d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
	kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
	pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org,
	vigneshr@ti.com, willemdebruijn.kernel@gmail.com,
	daniel.machon@microchip.com, edumazet@kernel.org
Subject: Re: [PATCH net-next v14 3/8] hsr: Add a magic header for sending PTP
 packets
Message-ID: <20261210205648.uqtaVfhw@linutronix.de>
References: <20261203-hsr_ptp-v14-3-1511ffd4c362@linutronix.de>
 <179640695177.3146.2663103305771169996@kernel.org>
 <20261207105356.cuR1hV9V@linutronix.de>
 <willemb.442884ccd09@google.com>
 <20261210100410.or8S8YfI@linutronix.de>
 <willemb.106edaa6524e1@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <willemb.106edaa6524e1@google.com>

On 2026-12-10 13:47:47 [-0500], Willem de Bruijn wrote:
> > > AF_PACKET + PACKET_VNET_HDR
> > > with VIRTIO_NET_HDR_F_NEEDS_CSUM (csum_start = 20) and
> > > VIRTIO_NET_HDR_GSO_TCPV4 / UDP_L4 sets CHECKSUM_PARTIAL
> > 
> > If I get this right, I do skb_pull_rcsum() and reject GSO packets.
> 
> Not sure, but if the HSR code does not expect such packets, could you
> detect and drop them, rather than working to support them? Might be
> simpler.

My understanding was that was possible to get valid packets with
CHECKSUM_PARTIAL. But I can mark the v15 as changes-requested and repost
with rejecting CHECKSUM_PARTIAL packets instead.
My packets get here with no checksum so it does not feel like something
is missing.

Sebastian
