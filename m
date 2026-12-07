Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642719;
	b=pDG5ntgc6Z8VFTluUadXSXL96GIuGzT0QzOwGzoALxRwVSVenhiBko8DpI7L7BixlEBb
	 wCocwBBG8Lj+f7eGOzZFuK5kAaD9eavmbFdTKLL5umIdnk1aphQO0/wElCq1fsvVPulxQ
	 jrrFLK370hF8T48EczR1dsFLQMZUCr6CRMN1+Zj2TyB/KCHOHUW2772X/IEoiOr0ExqBJ
	 yAxOZsf0lugojaO64oRSedBCQdh152MUC90OkjzYJwVv1QOUnh5UFr9FsAC8/5mrdwBnL
	 dduoPhqV+HnY/TFzKtBsTu9fnS4VuYKyDcfE8vTFCTYSYZl+9N/jm84dHVIOdKb2U+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642719;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=EpOcNEzqAofa75DMvlUL/4qk7sgusWdv5jCZNviRaEc=;
	b=bumEmgtADslq+VmbU5L3rgkaY0Xz67giKxxM6CnaeYr/+Rc0Ik4iyhXqoWE5wKrybRUD
	 oYrbpVY0Fr+6Y2X+0SLA1jJjuhXAGZEpA5IKBTWLPQ59USUqE0Xl/p2mJqSW3famADVyP
	 MQvEXZ6sWdoEdn++dlO59IlGbaY3rHDHJGXtLrhSe3m8ojVeJxNiSWKDYPTawmlP0KgIJ
	 HIRxM1AyjvxiB/FKdxoL9htS0oaJQzgAsCTlnt6Bzwn0oHGwQ/ezFp4wra5jLk8SvaR6M
	 fi+yPyKnSJeHDasXQ3pdMtKKNK1U1JZ9u1cObAQHoUo/JAJ0EpkIJ9AdGVzk1vhAqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3sVFhumT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iUgAsO5E;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC57606A324
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC57606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3sVFhumT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iUgAsO5E
Date: Mon, 7 Dec 2026 12:25:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796642717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EpOcNEzqAofa75DMvlUL/4qk7sgusWdv5jCZNviRaEc=;
	b=3sVFhumTViS+cN4XJn6J2wECG0GeEMlvH6SfbJFuF6qi4qGsTHSLCuGRbqdvztWX5Hjq5i
	U7QhIwCoQ2cFpA6FoJpU9qYGI6HRHXsdiu5EiXio9U44Z8BqaLt+puEZ+GafnvUpDhTJR2
	M0fRErVcZNhvfmYShPLHeJS1M41+Pb2BxXmPENupKtLKbADF/XJ58BbpqJF1gpIyaAYloB
	8W/GfabNRsgz77thQlMU83uz9XkOxtv2mrbxywEulxXThNUvDsgKetX73t8oMxdoPyXEyP
	cOG80ECRn2xt3OXj/eB4MBYiOEqPr+TcrphEpno2nrm09qUgZY8YUNwF0gyDaw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796642717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EpOcNEzqAofa75DMvlUL/4qk7sgusWdv5jCZNviRaEc=;
	b=iUgAsO5EwxuyAwl2NjCrEHfmQsGe5FB8M8ikRZKEa22ITrb9GL0FLAaqJNAbBZT2BO1br3
	V8YWRdp6VUBxVzAQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
	danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net,
	fmaurer@redhat.com, kuba@kernel.org, neelima@ti.com,
	pabeni@redhat.com, praneeth@ti.com, pratheesh@ti.com,
	richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
	willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v14 6/8] hsr: Assign a socket for cloned skbs
Message-ID: <20261207112515.LNlYrIxs@linutronix.de>
References: <20261203-hsr_ptp-v14-6-1511ffd4c362@linutronix.de>
 <179640695518.3146.18120858440869969765@kernel.org>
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
In-Reply-To: <179640695518.3146.18120858440869969765@kernel.org>

On 2026-12-04 17:55:55 [+0000], netdev-bot+sashiko@kernel.org wrote:
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
=E2=80=A6
> [Severity: Medium]
> The changelog says:
>=20
>     This does not consider PRP part of the stack. The specification says
>     that PTP-PRP packets do not have the RCT therefore these packets can =
be
>     sent directly from userland skipping the stack.
>=20
> Is that accurate? This branch of hsr_forward_do() runs for both HSR and
> PRP devices.

Yes, but the specification says tagged PTP frames for HSR, untagged PTP
frames for PRP.

=E2=80=A6
> Should hsr_ptp_parse_header() reject the inline header on PRP_V1 devices?
> Alternatively, should prp_create_tagged_frame() handle req_tx_port frames
> the same way hsr_create_tagged_frame() now does? If neither, could the
> changelog at least describe what happens on PRP?

If this is tried, nothing bad will happen.

Sebastian
