Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498379;
	b=W5WwW+0UgMWbDMHpmS9HA3AoIVmNBQ4lfaw91kFDLoozgOJvQrZc/fA0CefTmEAMxOXK
	 qcmy7yMslDpVIyYKAUGjJScLRzhkJX/0rc+vuwYO4US6jkT7Xv+cI7dDVR5Asigr9PJXn
	 +sXs4BxpUXnmJBXdcmAtNFQVBM57rbwR6kjTDcyr8hIdl6xydIf78DwloNkAUDm5gQ/r5
	 gzI5eEA9eWg2sSz+6zSMBJq1JN+xt13Gxucv2hyS9h6plcTgK5qA/K49ByQMRtxcrTLhX
	 xk/VG99bxMGYJssp+zyExIKw7Z6ss3q7Yti3ekalAuixHIwKPtaoPDh4qSLV5V3LRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498379;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DzzpxZe5AI4urN4EyXhRSYKWkOoHM51CarVNUw1FsfM=;
	b=1hDsa6Yrqj89lYubnflMAB/SEl+sKHOAJPd15AdhtHSHsdE0cdMIMJSBaIETTFxoqTwR
	 qzpA7QvtJ9dpQRNDm1yCKh2ujah7KzZ3aZO9+6CAfBa5ttkLSIbtmxvBMqrurWmjabQ6J
	 /kyShirFb/sqgIerlP6J5M2I1LVdFogOMt7czj2byD8dYkXRchgIV7E+lwevx71uCW/vZ
	 zFYNHBiaR7ptcfavaCPlmxZ+0+1yc/xVXxyV2JqpNfx4Bir/GbAu9F/3k2lGCGhW5Ig1k
	 nQzRskvdTtwplqhj5Qls7Nz9J+HKQinUjUn3vMYQpftcl1y/HpIEejvRMT3tnO6XMAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJyGap3a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD257606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJyGap3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8BD1F000DA;
	Mon, 28 Dec 2026 22:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498379;
	bh=DzzpxZe5AI4urN4EyXhRSYKWkOoHM51CarVNUw1FsfM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UJyGap3a9D+cFYU4Cxn6mICpKzdZb/lSOUWwKTKJzT9buuUBo/CSl5JHcB0AhfCxG
	 eAKvKpDqQE2jbirhvufnTn1DEVzQFyh+Y6fdbQhcTcKsEmjmhPi4CXkDiQnuxZT/Nh
	 Sc3FcHnI4tbWLw8g42+QzOVqV2HrXeYmqxpp5Sxlmt2IY+pcJdSMsLb/a+gAjIVWF6
	 z/Oa05TWchwRJ+UsDOiBD79UqQkGqUlQEufrSQ+8qVgcQlB1Jg9mjVPIuRG3XYw90b
	 Ah+m1OWo0eOyiEyIW7OhVRsK3dazZgXSJgCzJ5oVNk3GGJBhr0wbVdW3Z7+xquSOBK
	 bZlB9bOabkcEQ==
Date: Mon, 28 Dec 2026 14:52:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: =?UTF-8?B?w5ZtZXI=?= Mete Kaya <omermetekaya0@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Marc Dionne
 <marc.dionne@auristor.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] rxrpc: Fix bundle leak when a client connection is
 replaced
Message-ID: <20261228145258.7862ff0b@kernel.org>
In-Reply-To: <20261228193909.382292-1-omermetekaya0@gmail.com>
References: <20261228193909.382292-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 22:39:00 +0300 =C3=96mer Mete Kaya wrote:
> Each connection in a bundle holds an active count, which is dropped by
> rxrpc_unbundle_conn() if the connection is still in its slot. Once it has
> been replaced, it isn't, so the count is never dropped and the bundle lea=
ks
> with its peer, key and local endpoint.
>=20
> Drop the count when replacing the connection.
>=20
> Fixes: 3bcd6c7eaa53 ("rxrpc: Fix race between conn bundle lookup and bund=
le removal [ZDI-CAN-15975]")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Please don't CC netdev@ on rxrpc patches.
Send them directly to rxrpc maintainers and leave us out of the first
round of review.
