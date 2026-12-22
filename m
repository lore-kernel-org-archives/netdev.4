Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982853;
	b=edqH+9WwuUTGtaT8aJ/eN990REZr1pncWcQ8FwE4dNdzlBypkO/w32jwDnOzw/DNgivh
	 ODaipQzusKTG9oGUQKL+RMiC59Z170OF/9vHMxK+EJO+ndDmFtDlP/AkmGZoUWXNhkbIG
	 L1Bz80CJ9jz2PSYc9MAh/aTzajmwZnH+LFbRtJ67LLPRwvwChVFw8QycjtKML5jAQc8Mu
	 Vf59lazrvjZ4Nwt4QtylQaLaR/rnbPH/51dTspzmyEf/eyNUoCl3SH0UthKB/b9FG+ayt
	 P7woWjCgk6SLaiyVjExYWzjVMJ1kWsxpjdiPfZ9pRz8IA5DPfsBQtiwNF+n+vXK+2vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982853;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Kdj6yajymXsrYUNvuUHtaoAsIJJqqcJ5ywkyNmzT9k=;
	b=4x+Vultr3xtSnnsWJ0UW/bL6FR4i6zpruhhVzDO7MlCR2/OnR8KkL+2zd2qRneb9CSEN
	 RgV2YZjpt5pYOxsTryfqXyJ3/vEoOWU6ExGgWk8zkZsgVY9XMERtfWsGCKqv+0xkUnbsj
	 sakm+P07B2TKFqwywSEwefX+H0Wxlb6/L+mcK9yPgdWSxixhQ0n97FyFB8XujZEi/2Sga
	 uaGoFsWHhulR5SGKK0Em8ZCLdDs7m0LcF8HXLGgkYEFCR3TkkSzApghvvzYunbfx9RxFN
	 8Y6hYDt75tjZxOxaOuk+jAwNFnerloEQl5nUy1cirQL5V2zuqni3+epF6dTwuA6HwqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMBVLgmv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A782606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMBVLgmv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78ED1F000D9;
	Tue, 22 Dec 2026 23:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982853;
	bh=7Kdj6yajymXsrYUNvuUHtaoAsIJJqqcJ5ywkyNmzT9k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jMBVLgmvL0FNQLMGaQ4Ipyvq7CbNZay5ebToENke1uTVtn97HnllFQDRdTaHTX7Bi
	 BliQ+m+QlTlVLHOgivmYNSNPgBSAvXqwFdWYATEtCqxAlbgXDNf/VoJ6+nUfHd6XN9
	 aRHQepJBa5Oi6H23GREI9Tbwd7R8AkcAiEewrafRhwvh894w9qtUFCdAnOghGC2Nli
	 tILI7n7oQh7UuqABhYcGU/w+xg/ikyG80A4CoN3iZC7sVbC7agBvXmZVvvAwMLR2Z8
	 iwZVgow6aAcCM+3V+f4ZeuGdzdhyEpeuE7QB036CuAQiLQGskWZ8qGGVU8nqCan7ss
	 d9ybDthEf89og==
Date: Tue, 22 Dec 2026 15:40:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Naman Gulati <namangulati@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org,
 syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com, Tianyi Gao
 <tianyi@cloudflare.com>
Subject: Re: [PATCH net v3] veth: check NETIF_F_GRO in dev->features instead
 of wanted_features
Message-ID: <20261222154052.01231860@kernel.org>
In-Reply-To: <20261220002350.3441721-1-namangulati@google.com>
References: <20261220002350.3441721-1-namangulati@google.com>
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

On Sun, 20 Dec 2026 00:23:49 +0000 Naman Gulati wrote:
> veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
> of dev->features & NETIF_F_GRO. It originally inspected wanted_features
> in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> because attaching an XDP program used to force NETIF_F_GRO into
> dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
> when using XDP") removed that manipulation, and per the documentation
> dev->wanted_features should never be referenced in drivers.

No longer applies, please respin
-- 
pw-bot: cr
