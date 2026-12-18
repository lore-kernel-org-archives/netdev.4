Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569059;
	b=nbymNH6gU/ET+PlrhSKtPWCkxuA6jiowOriwak+m6mgEQecGDaWw9zBGIblKfTfEWq6V
	 909bwbSZ/n+DK9CSDwqw12S87b1duRkMRbqQxMAdgO5StKNYhrlmKdDtzJlBf5/BgQH4b
	 fttnRzAdW2OJD9ogcBOzyFBfMYK13YbvRxeZNvu2NPtPVXOIloTufP2GCxafew6c74YSk
	 +G7dfElHjRbLl7dlBnYyHZg0Ue+9CEEzcO+kiCxpj0NP5iFSiqAKM+xOivgIQRmqX0LS6
	 NZtXDD1v3HL15zK0K1Md+NesVBfLHW6VtRnAVbvytu/AappWscqPhGD7jX7SuXqqitQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569059;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=wGWWBuLh5cuNKVkpETUNc0cgdflcly5JK3n9MqgVfUM=;
	b=VdlR7PT5kvcxt+swm1llf0e+sfuZUX/c9ti5kj6geQ6ngW3CGs5b4z3CeARKQ9xBF/cG
	 HeY5F5KhwLg2cQ5vyORettiwopAsRsKK5u3b5zk2GYwAjxjy5YU3layDRi6c8n92dx+oR
	 VClV0A9q2JOkpPlY1r02eQE68rdWJXmFju5FviR8WPQjhxb86R2cBBWjKtL/aCvgHnOjT
	 UL5X3/ticqVX5FbXzGfn0w92G2BKdpzQ1+yDREjZhIKzVbdtik6DANeQO/K79/MNl6wnE
	 pDgbH1X365Q/L13xLZHd37YD079U8bIuNH6rsEjS4Tg+70uH7G8S1O0jH1dkdx8UDqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=DTFgHVzv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EnZVg385;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A3F606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=DTFgHVzv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EnZVg385
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7D03A1400228
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:44:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 17 Dec 2026 23:44:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797569057;
	 x=1797655457; bh=wGWWBuLh5cuNKVkpETUNc0cgdflcly5JK3n9MqgVfUM=; b=
	DTFgHVzvuk1tHP7HOxLagIaSDRByHvZJRNSJ8U0sed+cAAtRaAfs/d4xZKMYckq3
	WAtwd/HkxiqermzlKE2NpNNpmqxjDUFtdKrpDOSX2GEg734jfXihJ+uQi7u56TBp
	KKw/LzXQuUljIubXla/rVRmCfMgzkm3AjEkpAOrB9ywR83soe4y+C+gHjsEH35jW
	+9/HkwPIceXH8wwng92LPZ/KnSvRgYrVhPJ4C0uHJ9vB/0DzprMrYJ84hSUo0b13
	je4ZpZfdYbIrl8sPwJkqjNYLKIm+ZxxaHtnYp/R3yZxmdeeDzTcG3z+WEQzov3DB
	sErxqs0BgkRUnFCOSC75Uw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797569057; x=
	1797655457; bh=wGWWBuLh5cuNKVkpETUNc0cgdflcly5JK3n9MqgVfUM=; b=E
	nZVg385X0h18tGc93tRT/wuZfoMwpRfo8eVxhrGXcqLJk4xmiuSaIIPVO5yZp6SA
	epIj4k47LyzXoCC75IG2kCUV1Ixu2xESh7if16nk5PY2aQWgoqckmltaYxgVX+NG
	R3PtFk2rKZiCKQua87wIEKNZuPVz8yqdHm4UV0COH9GDGBhkJlhSO7h3fXrAw+wg
	uHPuZsFnT+YsP4AYYOlicjUkJEGWWPxVujuSkQ2eqEAu7EFkoMet6f4IhvvzZyLw
	3vY87NCxaxbxCSt9TP2bNbtkGuJMQh5d6/5goNBt5m7IbZvFVbNkvmzHawpgZBr5
	/xzA1DYRBRyIGlDiwYkUw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797569057; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:IfBWIHpaF3pHJmP8G7b+IQsJQFbGHqpZ48w1FmTsTOKKiWQ
	jLg63J5IfWpLYe4cRDZAVBe73UFGRT1p4wu2ohCZlBPTBhpneOeNFaLQx0UDGDGT
	pB77jj1gwZFpzZ5/27tk7ZrCXpdXe4e0hmjrx1LJQs7UsPIcUp44jSkEenqGMjwZ
	eckZ6B7oPPhtgiRsdG1IcMAJsewvPFD33Q8Tb/tV/WkvGheRDLPnwq/LK1ShquWJ
	DhcBQodmfkv1uw9Bsd7+qhmcXYUdIh3wOfXDAD7+HrPJrIWPQrrDtbAb5LvhP1dJ
	W10xlmZ1kS7KGX6lzyB6HP2AH88eWlUsGrEv35g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bQulomwtPa0FhTMxNhZX12fecP7VjBjpT4QALQNTLv8=:wGWWBuLh5cuNKVkpETUNc0cgdflcly5JK3n9MqgVfUM=;
X-ME-Sender: <xms:ILoka8ctESCYMMOgbgfAD26hIbluYf3wuZB92hfEZO2aWlwE5uuWpQ>
    <xme:ILoka-xt1iu9aqPiqZ1R1bXRTEnyhEIdjBY1PnhI45SPTMB9XHoY6eQGYmflNyV5t
    4_k8K6_sBJ5utOq6r5ZxA1d7f5puxgDcBvlXK8wqQNMyaZfQnOOePQ>
X-ME-Received: <xmr:ILoka2YEQaca0qA0oSK0dDMltNpe0Sz2D0DpmK5HI10eH7gOR5LxtGEy6CIKtSP1NuZooGG-2Tl-JskwWixowol7>
X-ME-Proxy-Cause: dmFkZTGnJWpiu8Lwc+XGS31S+cKn63rAshtueKfKer7pAG/OXoLHUPGweZMEaCmYheUEi+
    icr2k9ismsKyF7uY4ABVM14GbRQoUV5dZSSIB17nEWf6us77BMloYppXaemlyY2+P57b4l
    vqZb1pdj5H5FSzCXh1oUQVBeGjiMJe2aa3IL9My8b18Nkigvh2CnU+wg8qtOK+652VJof9
    7WwzB72r595RA6MuVZ6kN0iawfahLq/LsOHTzoF2w8NVWf5AmrOxdMrwW6LsJmczUWm1cp
    L6r7jGNiWgkdK7deaM3Xv+2ud+uqDQjmdzEzUudAueo/J0xW8jz511rd241Nhc6xKnVoWJ
    Pv9tx9r5BoxCsmhilAg9/XB6xjE7BpLXpEgyGfgjD3QGXtcCMjt/oEOp3qGO50JKQYlAyh
    4jzJ5BIAWwzriqmprJk0vm/F93kojFizw7M2B5y5/I0v8uqBwZYp99PU/KgJT70Dt9ZBmj
    UjS8j8ZGQYtkxJ3U3xUUe84s6HlKW12njghtwdysNr8EXHJhXn0M7rfVJhqUg4s32tRsgz
    pAXO+j5ffHyTWD3Dy9gapV9oS71zP2eP5zrC3PfXS/pHKMZbbx8Ko/wUUMNaInO7BAE6oH
    eDiRKs3XMxnCH5RbnjEqnEJ9W/0JIlyLS/AruzPbWVrpet7+3th5fcJRpIJg
X-ME-Proxy: <xmx:ILoka8LP9ErtM8PUi9XRUZdD17XVPR1Wk3fz5aQ4zlJKYse4uElgUQ>
    <xmx:ILoka91cGTPV37oWf6f_meVjqEMV_eCMKBRO5GxNa0QMoZq4cAaNrg>
    <xmx:ILokawLJ9cnql28xbP3RfUpAgc3F-nsc1Zj5ayvzt5l-_xgldBI3UA>
    <xmx:ILoka5NXhTOqZA_2fFNJI40F74y3ApJ-15ffI90-DLTRgFKXx_rmag>
    <xmx:Iboka_OtW9bKwN548PLzZBevEQXn_u70ntsCuCuEE5CjZIqXHP59GDbE>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 23:44:11 -0500 (EST)
Date: Fri, 18 Dec 2026 13:44:07 +0900 (JST)
Message-Id: <20261218.134407.2952675269963059.tomo@flapping.org>
To: kylesonfon@gmail.com
Cc: fujita.tomonori@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ojeda@kernel.org,
 netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, andrew@lunn.ch,
 tmgross@umich.edu, willemb@google.com, horms@kernel.org, boqun@kernel.org,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, dakr@kernel.org,
 daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com,
 work@onurozkan.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] rust: net: phy: mark trivial C wrappers as
 inline
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261218003816.72696-1-kylesonfon@gmail.com>
References: <20261218003816.72696-1-kylesonfon@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 16:38:16 -0800
Kyle Stanfield <kylesonfon@gmail.com> wrote:

> When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=y, the following
> trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
> vmlinux:

[...]

> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>

Reviewed-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
