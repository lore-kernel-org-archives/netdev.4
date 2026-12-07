Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642449;
	b=ADHiEo163meQrX3sevpcMO0gWsek9kL5oMmaqS2DqHYxVaS5odYTCXImY0NTlM/FTiiy
	 fglx/wuUbt5Hhv356aLjocOsXVGRY7kiTwRRhUE+8WKYp2NYi0qjK8VC6ThUNjoTQBW+R
	 lWNm938PDp1DJkhzCkXVRL3Ax42kLMX4L+UgI4rD9xAnUWuXTkruI4/WxZI/A8vOVoupi
	 bBlUmgtsflZ75VvoADFLQ29ugn3pyapvYgl/BxjqzVocCeliYBhyGBNA9aL6Skhy92GAH
	 sf4FPUE8Mdr91LZRXxU7vqPL0sA5n0Vq7M7sgqQukLOZM/sgJQGQMyidYx/rPxJ1CQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642449;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=v2QnwhjOC+m0gkul43SCTc9XdtQypQVWUgVXlepZ3pg=;
	b=NygbcQrxrQOMYVztxrWLErsDCUAZcy8FM1N+bUm16mt+CEUYhlpUHLYQcOPXDpLcY3Go
	 Aqkscig+xV3PgTOr+lzBBhwdurmZwNDn2ZV1QLdM1hW7aJOIfRymGoU5AtBbt/hEh9gGW
	 MAH7cCTJpskcoUquICYDwWRFZod3O3b8hZBRADWfkMo+5TxKwkY5rdwe+mlQ8glTeM6dG
	 m3GJwc+fDZCsuKk1/K9oDNodir8bTH5Rvh9WQV3rnwqB3HC9dOyWA4AxuL7un/hfyZVxm
	 C1WxDXe/x84XMY8l5GNinrxIbpDr6QTTo0y63nKMfrwFrJE+znch8O93E8VXTj5ibPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KGtktHpt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ws94pvuT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA685606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA685606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KGtktHpt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ws94pvuT
Date: Mon, 7 Dec 2026 12:20:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796642447;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v2QnwhjOC+m0gkul43SCTc9XdtQypQVWUgVXlepZ3pg=;
	b=KGtktHptXU+kAjMmSUVKYWlkGqHmlaH9fctp6T53t1xSMO/p0t0KhnBOVUqC8bObb2gLoC
	2dB5gkkxcRbhw+/a+0Q84FZ8OdExIaeF9iK5brW69Ri0IPDx1zAkPLr99E4NMaEgK6lXfL
	m9tAj/VNSOTNtyvNWphfTFrOHdipOdVV35/cB+FQEOAAsFHu4qKaCXFEghMflzEmoNoe1o
	NPcA276zQx6ZYAMcbdnk4JG4IGja1vSw6KY76gPyoMSqCg5ov/8ZT46iFcs6N+92XuNo5E
	rplRdGg9EEsVH7AkTMhGDIlCWOd0mtu6HLvICw37NGTyXSFubEB1MMKzG6MTQQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796642447;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v2QnwhjOC+m0gkul43SCTc9XdtQypQVWUgVXlepZ3pg=;
	b=ws94pvuT2zn4UPrqduhn2ukcc0rERUU61ElJJ/S0xD2yWnWaPAfm3KQzQ5OKb70o3ghFMj
	vXJ4lZ2RVQKOB6CQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
	danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net,
	fmaurer@redhat.com, kuba@kernel.org, neelima@ti.com,
	pabeni@redhat.com, praneeth@ti.com, pratheesh@ti.com,
	richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
	willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v14 5/8] hsr: Use the port and header
 information in hsr_forward_skb()
Message-ID: <20261207112045.Qh9yrpuq@linutronix.de>
References: <20261203-hsr_ptp-v14-5-1511ffd4c362@linutronix.de>
 <179640695343.3146.6076172404925884597@kernel.org>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <179640695343.3146.6076172404925884597@kernel.org>

On 2026-12-04 17:55:53 [+0000], netdev-bot+sashiko@kernel.org wrote:
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
=E2=80=A6
> - [Medium] The commit message says the new behaviour "is only used in the
>   pure software version" and that HW offload "need[s] to be addressed=E2=
=80=A6
> - [Low] Only hsr_fill_frame_info() (net/hsr/hsr_forward.c:680-686)
>   handles the new has_hsr_header flag.
>=20
=E2=80=A6
> [Severity: Medium]
> The commit message says "This is only used in the pure software version",
> but is that enforced anywhere in the code?
>=20
> hsr_dev_xmit() parses the inline header for every ETH_P_1588 skb. It does
> not look at hsr->fwd_offloaded or at the NETIF_F_HW_HSR_* features of the
> slaves:
=E2=80=A6

This makes it work for the software support case. Hardware offload will
be looked into later/ next.

Sebastian
