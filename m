Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073663;
	b=xKTm4AOTDWt4lOZwoIyr/Um4SGLaBt+GyZYsXnMTzEXPMK4i3Fc2/od1l8c4U16j0cLp
	 clQnjq2CE9mpbVJTzr+2tZ3ZTHXdZoYf3s3xYQmZozoRXtoj3SZDM40jYwlzT8UCoQ6OX
	 dAmfLDxJVHeO4SCdSkfs6PZPppQd8jk6YgyjMIJYcbc+OL7FvEYfW3zcAy2lZ9Kver7Jn
	 1xs/70PeHq/1+iER7OSzz5CmIvqtdEXFZd8wzEKEhF+sJ84vxARZ2a3uZp+NjqwKQZWqS
	 9qu9pzhkL8yTf5qPrXtBJ0nWu5NJS6PFrnSOGgeVNvSJoOl9a+88SoMubN0eHC0Nrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073663;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=3ukiSjV9IVPf/p7g+iBXJmn5/QHCWvHcSu+g0NgE0Dg=;
	b=vUqCBJD4ob4Ka6LSooBtBon65hIbgk2LrmtlcVZi4PlVBHQ1UycRKMf7aGMcqcKsvL2K
	 1qfaoSx3ZT7asQmlcgFVft93F5mnZ5u3yfKV1e9yV5swE8pUFFfZWhU810U6VeC6O7iFL
	 PFeh7hWWd2pd+zr4kwRNJWG0xr7U081mff1c35bASRX05RvO/GwF4tdAPX/fEm2hY8ZZV
	 oNfzXCmCKJMqLc0PQ1+98V3IgbCC6RgVTRljwGe8c880+Fn95QMXXj+/BT4FodvCQmMK+
	 zeIo0OoGtG2/r7Zbz4SUkWweKDItm5Ct5A+5KFHYahM7Pw8+FOLeoqMvFzdrUxumrEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DsURoNbu;
	arc=none smtp.remote-ip=91.218.175.248
Received: from out-248.mta0.migadu.com (out-248.mta0.migadu.com [91.218.175.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE02606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DsURoNbu
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3ukiSjV9IVPf/p7g+iBXJmn5/QHCWvHcSu+g0NgE0Dg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798073659; v=1; x=1798678459;
 b=DsURoNbuF5a7p6vhtVRY8RT76Ek3CIy2EDpCOK+X32Vb3vF02IDot61o3J6DYlcXLTJfTDBv
 2CXdYso89WoErjO0IXCRAjEx/2Gdl3gCvruVqY4xdaNTqtJSTPFj3LaSPi9ZQGd3FQmDykG1YzJ
 kDOX9rlgw3jKZBjdANLf7tOc=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12f1a6c65cfb39a6;
	Thu, 24 Dec 2026 00:54:19 +0000
X-Mizu-Trace-ID: 12f1a6c65cfb39a6
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNSJWZENB6AH.3AR8XFC497KTW@alps1.migadu.com>
References: <CAL+tcoBQjS5eKHBL2p_tnE0+GMR7+AFqCQDF1GgnJYqbPZKU5Q@mail.gmail.com>
In-Reply-To: <CAL+tcoBQjS5eKHBL2p_tnE0+GMR7+AFqCQDF1GgnJYqbPZKU5Q@mail.gmail.com>
Subject: Re: [PATCH net-next] tcp: fix Sparse warning in congestion control
 default
Cc: <edumazet@kernel.org>, <ncardwell@google.com>, <kuniyu@google.com>,
 <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <willemb@google.com>, <horms@kernel.org>, "Gang Yan" <yangang@kylinos.cn>,
 <netdev@vger.kernel.org>
To: "Jason Xing" <kerneljasonxing@gmail.com>, "Xuanqiang Luo"
 <xuanqiang.luo@linux.dev>
From: <gang.yan@linux.dev>
Date: Thu, 24 Dec 2026 00:54:18 +0000



On 2026/12/23 19:18, Jason Xing wrote:
> On Wed, Dec 23, 2026 at 5:49=E2=80=AFPM Xuanqiang Luo <xuanqiang.luo@linu=
x.dev> wrote:
> >
> > On 2026/12/23 at 17:04 Gang Yan wrote:
> > > From: Gang Yan <yangang@kylinos.cn>
> > >
> > > Use the RCU pointer conversion helpers when atomically replacing the
> > > per-network default congestion control algorithm. This preserves the
> > > existing xchg() semantics while making the address-space transition
> > > explicit to Sparse.
> > >
> > > Signed-off-by: Gang Yan <yangang@kylinos.cn>
> >
> > Just a heads-up: net-next is currently closed (until Jan 4), so this wi=
ll
> > need to be reposted once it reopens.
> >
> > When reposting, could you move the sparse warning into the commit messa=
ge
> > itself (rather than below '---')?
>=20
> Agreed.

Hi Xuanqiang, Jason,

Thank you for poingting this out.=20
It will be fixed and resent once net-next reopens.

Cheers,
Gang

>=20
