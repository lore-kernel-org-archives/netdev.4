Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643001;
	b=zEae+s1KSgAl2vz0Tc/z2yXVZDS4oCKFILMg11okms20y5aN8v5cltzeTxxd0ZfLYCrv
	 okU2v1EM2mxDs+ztYCayV4uxJhNw0hV/iqu1hsxvWrBggdajprDp+i9PsI9IAWqOsXyky
	 ZSUlNQvefxPBUc+MEO1EnhpIimQLDbAKSaGlGvsGhY7OIpshbrq3ywikequiERDUYJUZn
	 RTsYcU7DfUypLzu4OloTF96ALSBwoYKyF4tCmPmdGPXHCgBu06mz+pi7AqLc7Ykns49gM
	 dVBMlzJcQY0slSBPsoc2GYc/afNzSoG2QgdNMLaQJndB6PstPonT9578Mff72tHOhxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643001;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c2wmyyPqOujtZAtXE242hq0VHmOyJdwQTnjorIPDjWk=;
	b=wlu1XL8+VK13w+GGv8reRaPZLf3I9Nhr2A0zhPJ6emXU6KtPuPYRGByUt4ggUqcGTU6U
	 +TaKIxNFkCC2MZOHyBI9VuVgrWF1TboVupORvabaXTV0vgMtkkb3jJt9mh0KxoJqUYg7e
	 JiiAZsUz5jRWY143aXidH/WhHqsdPoIZRt0iBk0u5WyUYOacEIXbdL1aF00/SY7tp1T7z
	 wbnqdAX1+W0aWleaAxckKxzZol8/EQmw06TlPPKPpgXU+0M9tN6fbECVXaGVEYZLTQ1tJ
	 UHyFfZOoJTH/gh4UYpe2wkwNBCf3JdOmMSridWDAVNNwzhO7pYPZOGOJKHh/zgStbaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHtl6OBM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D5A606A687
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHtl6OBM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D563D1F000DA;
	Wed, 30 Dec 2026 15:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643001;
	bh=c2wmyyPqOujtZAtXE242hq0VHmOyJdwQTnjorIPDjWk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FHtl6OBMdsSbGhkElqpJTT+BnTuUEeCOoCanXmXr+AnTdj1rJQwVvUqQJLpQ32wj5
	 3ob7nF+NrsGe7ZWDJAkAMdhbBcvemGH4BhFwFLtqqALkmHu2b9Ell3UdaMArPLdl37
	 gu20ANNeutVXLNUSQe/NC8zDemBXfM/BrAdKOjS3NXrbNCwXzPllL6YpdpSHKb+9n4
	 vtV/gSoXMEdjKtQ0bwyvRaHHLuVF2e4zb+qivUUhwWeTYxDLfGSd2EiJvZmTGt8+ps
	 313lm8ZM+VLAm108gAiIcYcWy0tlrJUrFyLONV4g4YkD0AzxBtoImaxhktLSQsd5sJ
	 inWoa0Jj7j6VA==
Date: Wed, 30 Dec 2026 07:03:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ido Schimmel <idosch@nvidia.com>
Cc: Willem de Bruijn <willemb@google.com>, Fernando Fernandez Mancera
 <fmancera@suse.de>, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
Message-ID: <20261230070320.04e72f37@kernel.org>
In-Reply-To: <20261230124838.GA1367402@shredder>
References: <20261213142444.4623-1-fmancera@suse.de>
	<20261216113212.GA1917794@shredder>
	<willemb.332bb7b19078e@google.com>
	<20261219063938.29ef2848@kernel.org>
	<20261230124838.GA1367402@shredder>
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

On Wed, 30 Dec 2026 14:48:38 +0200 Ido Schimmel wrote:
> We are left with some hyperscalers that "liked the idea" and others that
> "raised interest".

If you mean me - I don't see any practical use of IPV4=n within Meta
today or "known future".

It's more that for me the patch set lines up with the general industry
scare about security. I'm not sure we're doing enough strategically.

> Yet, after more than 5 months, the patches that change the core code
> do not have a single review tag.

Maintainers don't generally send review tags on code they can apply.
