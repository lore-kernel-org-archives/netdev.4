Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753638;
	b=STCAQzwwUcyFlTpAHvaGpQrlgHkxhtrOitr9iuhhJMkqPUCYLH9pTjLiIuh9DLqjECoq
	 8bAFOaiKYdhnedZUAZ6dHo4ycuH9CCdm3ZU8aZzVGOosEXZLV30+cXLZLVJQHi3yqMgq4
	 /wr0Xe6GzJIBJ6tjrYG32C5V4vBjjFtH3idbnhqKlCkcrhpmmUTdoyYXXmor7QiRqlnY6
	 l9kBPXZhj6sexj2PGiCHqz5YKc4HDz4w9muwlWlAWxumZO7AOszc+hNdhJtzgsp5xZSop
	 1vNIGJ+UlOkGeCec0XDyOQhmHn4Tr/fA6aI8gwelQrUB2c65AGZ2kzM1s4PO9oJ04Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FsFiR3n4eBQ8KJEuSdVj4ZZMVILPeFH/eL2xd5tWI4A=;
	b=gFt/lZDbJrgP4xsiUQ7mZgXzhARRrQmINaG1/lLziEWaiDF6WkFMbiBBsiz7hHQuDG+5
	 tTfbpJnr5zt5UxppAIF50EBSi1byBonbFKR/NptdePsQ5G5NAVzWFKIO8O3jf2xNw+juK
	 5PEkv9eqvjINCRLxnMO0bNUgk8NUou3E1wqORRdvxldjBHkKSCQ4Mr5rmGqcv3/lKPXua
	 WJNWYx212cWDiUM6qNyKIubPOwpAfOns65TBPPhGZgnww4xDaBj3d3OmKtZDOPEwMIEem
	 gmr+liVXQa2lxJ0emYx/GHAHsDRgn8OJGNih/lrLr2QXNHwgeQcLxlf0cwVyN9b/+LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BQGGVYlr;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660AB606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BQGGVYlr
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eae7c48b3so121536891cf.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798753637; x=1799358437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FsFiR3n4eBQ8KJEuSdVj4ZZMVILPeFH/eL2xd5tWI4A=;
        b=BQGGVYlr0eVE6TJPxMDYWvn/4DAWqMKdlG5BFF9gfr/wASbFGLL+fRd3eCxH/BGRu+
         XF2fkwhJXNMB+JZCaq+VrKgH4tx4jBlrfd4/1CS1NHOumU+X3L7ioF1sobVQrNe0sfJp
         f6k5qlez9Jhfm1SiK4lisAaTdW/wZvsVOWlIdYCq6oEaOLg2CaOIOP2cmjcLPqnAi8F7
         xmUJY+DonfoZ6QiXaILOtCcWs5fraJ8GBvT3+3hM6h0CCFiMggSZZqoo0kMmWAZogjt7
         KsU0DH4vhV3miGPHdPMNuwDiMUnL10tCn7MSnFpP9YzX06hU8P7nY9UuNyuj9t9bGSge
         NNHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753637; x=1799358437;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsFiR3n4eBQ8KJEuSdVj4ZZMVILPeFH/eL2xd5tWI4A=;
        b=cr/Jf+pDBX7+vgXctUSUIxLXNGTK/N47iFZJFMRSSuX8I/qBEJGrgRZTEN4XZ/gH+R
         fN1ZJqjt1ccYTPcU9ZUiTuzOmy1DnXZEMA794qvR1dUGkdOXN/wvlh/7AosfZupcFprW
         X3sd4Eeh47cYdGKiWPp4qtOafiDoqMFCV3CciPBagvxRStIOkl+CRALIgqaw2MDGmNwC
         G/IOr1JxxU8pTBKWSAhgQGya8N4ZXdElbj28Owl5JtWpOYZBiUOhuZbFo6DIIj2m/C4X
         3RVATABSX60fe81Wl1Kl0ZBqgExDWg8Y9udHp6S3gXUsSQ3pWdPfBi+/4iP4BQDUuzRd
         ZsFg==
X-Forwarded-Encrypted: i=1; AL+hErGKw45tI8x0uBpEfOpuY9ovudzAwbMB+PfQIDHTshzoQ1/OBeJPJVKkRzi9vDUmOxXNA++N6qc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQs5wPY+8f9QUXD01/bGJJaFiwLZJesmBMOKu3YOw29GR+x82j
	xmH8kVUfMENpsTzhqhiHerZaSe7gAA6tquDHdUWKXuvI+kWubNzai4PauWqHNkupFL9hTi2sl5z
	GPTfP9pHllQ==
X-Received: from qvbej14.prod.google.com ([2002:ad4:5a4e:0:b0:924:5028:d3b8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:8d0e:b0:533:8f29:e5fd
 with SMTP id d75a77b69052e-5608f4b37damr403285931cf.18.1798753637114; Thu, 31
 Dec 2026 13:47:17 -0800 (PST)
Date: Thu, 31 Dec 2026 16:47:16 -0500
In-Reply-To: <179845822092.179043.813218919917208472@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224113636.647440-1-zong.carry@gmail.com> <179845822092.179043.813218919917208472@kernel.org>
Message-ID: <willemb.222ce4906550e@google.com>
Subject: Re: [PATCH net] openvswitch: check key->eth.type in execute_dec_ttl()
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, zong.carry@gmail.com
Cc: aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, 
	dev@openvswitch.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 1 (2) =C2=B7 Low: 0 (1)
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The new is_flow_key_valid() check before execute_dec_ttl() in
>   do_execute_actions() (net/openvswitch/actions.c:1480) assumes that a=E2=
=80=A6

This looks valid.

Please rebut Sashiko medium and higher findings or address them in a
next version.

pw-bot: cr
