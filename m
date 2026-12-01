Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143010;
	b=TS1e3K0Mr9DpHX93/sJy4uQhlhnX3CH69H8ek47w17z3Ob1OFArIKTmVA0hPBOKO+OEQ
	 NwX7bbq/DamfORUghMFVCdRAelaCf9eVmAJOuaTwGDvwyNIwPeHGxPo0VCcKbSeIvJYAg
	 4uFlwlfYXx56WVzyXNz/zYlARl9kWyJpfM+eBigo9cu342vRDY3j/mriZHWDwxi6CTZb8
	 KRJnPtPfarRXLm3+NDVCEng5ftvHWGiJ7vor/PY1Yb2RIzbKedeWDVybOMJlO3T9sLuG1
	 qlaaM9M3lWyXbclQHWoDoVCA1Tk3YK681UWBzi1pQbzOescSBwqgY6JeRoJ0SgdGeJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143010;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=aEEu2OMqMBhKqzp1rLdaBMrJ4esDq0D9cpjRZ/Ho/vk=;
	b=DTUFoWtH6w+FOO+2P9flIsqj3A1uVMUJ8a+8E3sFQr80efYEcLH/tNCAN7Qgm75Gxtt1
	 AOKEnMZX1lUd6OspFJ2iT5UEqP86nkMbb2i0pyAkeNj3WWAcMs00JuOf/stciRzJ2X30t
	 SYO0jmh5L1LJAAo65/bJYUhTE917FVhIgkmuj7xpRgieQMpOWP6bKsKTGz3aDoFo2r74b
	 pWoGEwKjJO9cxgmSBgdhbaqJ1CkA/Z2IigK/2qDcRarbEEeTt9uFriDpZ46e1Zzo1CIEI
	 Thk1BJGo1AKIEZfeYEG8dbOw/AdkHBTlAQkYCzVgHOmojqZloOeKlfDTgPJBjZkqTUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xq388drt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LSv4inz3;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA23606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 16:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA23606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xq388drt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LSv4inz3
Date: Tue, 1 Dec 2026 17:36:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796143008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aEEu2OMqMBhKqzp1rLdaBMrJ4esDq0D9cpjRZ/Ho/vk=;
	b=xq388drtfvVO7G4C6sS7d/CYuno/peHntadto1xVI5WsiVHyCNd82pfFUd2AJOqw5ttucY
	Z/62jVN8I0H/3IE/kQFte6JwMOpowEtATa/UwoPNbmIK46NLzjITk9dmub1WiQUIhjr9ie
	M7ufBab1mVpgtQ+4n4QGgkyqqWTV1nIT2xbrGrUVoD90LXPVwdoEnNesLbEbjxEFsLZ57c
	5mLQRJ+e0Q4Ty60to5Bfq/an+5XNgmPUSsqowUekQCzV1sGBSQkDsRPA2XIpcLGvjTSGmx
	ZpkVfH7aEqAaihLv/Sk7XtBgBKRc7v9Bl5yInu93HybUgLdOmBX6r0aFGe5UfQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796143008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aEEu2OMqMBhKqzp1rLdaBMrJ4esDq0D9cpjRZ/Ho/vk=;
	b=LSv4inz3nPVWuZjQSjGoCyh7pIu/lKt6LnXXDUJaHj6j7p/zl3w3oM7unH5r1+YRPJ76C/
	8zrE0VSRGKPQUrDw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
	danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net,
	fmaurer@redhat.com, kuba@kernel.org, neelima@ti.com,
	pabeni@redhat.com, praneeth@ti.com, pratheesh@ti.com,
	richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
	willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v13 5/8] hsr: Use the port and header
 information in hsr_forward_skb()
Message-ID: <20261201163646.GtzutwSw@linutronix.de>
References: <20261130-hsr_ptp-v13-5-598326208fc5@linutronix.de>
 <179611532994.3146.16083901140596742462@kernel.org>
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
In-Reply-To: <179611532994.3146.16083901140596742462@kernel.org>

On 2026-12-01 08:55:29 [+0000], netdev-bot+sashiko@kernel.org wrote:
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>=20
=E2=80=A6
> [Severity: Medium]
> The commit message says "This is only used in the pure software version.
> Hardware with any kind of NETIF_F_HW_* offload support need to be
> addressed separately". Is that limit enforced anywhere?

Yes, this was brought up earlier. Hardware supported offloading features
will be look into once the software part is done.
It wasn't working before this series so it is not a regression.

Sebastian
