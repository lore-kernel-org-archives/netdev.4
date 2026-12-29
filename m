Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508459;
	b=NOglNcmnR3lsmJ07p6iRd3UBEfxxmX0J4r9XD2VszAiUzpVkXf3BU+InRZwCLdxyqZnW
	 Ar89rhLCFrFAJVRK62KFMAvs+Sq8oaKcqq+cEz5EzhyXQy+rrooFP2/tVAcGOd4bfAEAl
	 /t0sbgpAnB3F6mY+evlh5Lshs5XcNd+Cq/+7aEqtextMrVEDDwlvGwCZfJd3013xkiB7+
	 RR2YWEjp6Fu3YyvISjCkR+kxSVJG9QJF9udWGt4EoaT5LVM/OSy+Ca8AxQ0yN9SaTZ0Om
	 YOS4+VjjtY35FmO9fp+p378/c9puGYqn5ylYxraFU0ZhqhK8JsLC84xBFaA3/ZhEaAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508459;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cfsrm68jFTJ553xF9FEWodTzTEoY1udZNs4kZeZ6Z28=;
	b=HlMv5UB0oXNp5nQdLfw+e6PvDprYcsthX7PALU/vHhmJ3hdf9RkqoVQ+PsgS2NtfIONB
	 GWZLRrs9B24IYzaK5cyQlbRQ8YAzBih8deEJvLIaqINfpTA0JwXFGOFZ82wMGHsRp7UPu
	 weWo3cnOvUrWQficOwa92xFJ/z21H62Nt2Q1fF3Z7kpjdIAhy9BeLCj1rjcNan8YfnbGU
	 r+frgoxuePZ8WxZFoxfgMphvKGCbuWPzMQ2VXyI5z6/3coh7bZokIE2mtwSFZA4GXyUzx
	 Q5/OH1WWNkOxqElWIz2qMAS3I87uL82JtjN+GvayvyR49SpwkULSliMfRe4iBuouKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1+dHDq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA21606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1+dHDq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC0A1F000D9;
	Tue, 29 Dec 2026 01:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798508459;
	bh=cfsrm68jFTJ553xF9FEWodTzTEoY1udZNs4kZeZ6Z28=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=B1+dHDq+jHnkTR9PlUWEjr5Zq4U45V2ncwSL/BP29MjO8Iy7d0wyFoybanXO++AlN
	 xR2JRpC0J+yF5++AuJi4soHKKllIEy9WjxD0spDKAhyKGsDeUClBUbBDaKJwJSjHs6
	 gMTIKgFl4U2K3r5D3WQ3bOnMm85xxPXR5+xX57gYE7b8fD14ucKaN6448ljg9duq5Y
	 iyZ3oTeE5nkf2bgEGzMtfLiZbpCmqqMnySttVXzG1QcE4MdhwVjDsss7Do7oTkrgIa
	 fJtLCNzsUEUIgPqpeDemdcKwDgvnKYBxWTdimppfwXASLhuO/qCRIXmFAK4v5hjXtE
	 F3ddLlG/HRE0A==
Date: Mon, 28 Dec 2026 17:40:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: netdev@vger.kernel.org, marcin.s.wojtas@gmail.com,
 linux@armlinux.org.uk, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH] net: mvpp2: fix fwnode leak in ACPI fixed-link check
Message-ID: <20261228174058.6fa21d0a@kernel.org>
In-Reply-To: <20261217120926.2743-1-zhiqizhangg@gmail.com>
References: <20261217120926.2743-1-zhiqizhangg@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 12:09:26 +0000 Zhiqi Zhang wrote:
> fwnode_get_named_child_node() returns a reference that must be
> released with fwnode_handle_put().
> mvpp2_use_acpi_compat_mode() uses it only to test whether an
> ACPI port has a fixed-link child node.

Sashiko says there's no bug
-- 
pw-bot: reject
