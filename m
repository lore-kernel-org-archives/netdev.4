Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594118;
	b=YTeSmKhLuaIPyzxCpU9Xzzs667b+lI7uoZOZ1oc5zldtdMoROD5l8/VtmU79ZAiZhWlM
	 8JnM+yM2kk5Q0pmVnvqBmrnKI4rtpbl98/5nw80yPF7fBh3F5c0Oe6PFBrjTllomkUh/7
	 sE0NO0sSKfliPY8HUbo0hsbWo9EsyZdcm/c2MX9hkqMt/JiYcg0nDeQPrHeU2P91nj7hV
	 C05pzqAzfgDxhhDQukViwcBvklcPaU+ldpqesewCXYfSzRAfCj99sqN8WteMuiY6H03B5
	 IyxlUA7lNZcxG6ZHG1pfmv1ItUn+PRmlaFa/Q1gDwbxap5T/XZqw/c0Bq3iql0GSUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NxcQSmoiCSOihavoZkEc2A1Xq/23IDB0w1KcfAg/+1o=;
	b=ULCezwHTA2/MuwNrB/mWwMO2Vdrms6PSLo9K42LPHbNqd1t4uqcOxBjm23XKG0JDDalb
	 dIjSqSPy1j5tUz/bsi3Z6JNscnppm2thlnWFKAZXMGDcuwBNqQ9uxrOhyTu6aucx55Oe8
	 o9iZsf09xM5e2RJ0SqjWv3aG2bkig05kMjxYIZUC0ruGXKqsuXkAe0LnveFd1IGfYqNcu
	 w3tgeek0DZbZTU+npQtHarR0ZdrLTxuT8Q57krsdSZWqCnWNgQEywmDiCmJunrfpTGXq2
	 LknME3PQ7kgcUuiIbhQyRthLd5CGOOefOl9/IIHik3VNXhJKTXdgWuzVkvD0XT0PpYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qXgNpr2s;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D9F606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D9F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qXgNpr2s
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a574bffso323607566b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594116; x=1798198916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxcQSmoiCSOihavoZkEc2A1Xq/23IDB0w1KcfAg/+1o=;
        b=qXgNpr2s9VUi29O7QrcDTeFdulFJ1TOAc4KOfHsCC9+TIcN/pcY2gHuVoHzHv1kSgw
         NIuieBf9e/P499rvcHr/yj2TQQMWku/oCADdM5irJeQPL6QtXtfr+5+tT37Lex0OZVcE
         m5eF2bloRRtoKxHaMSqzxvxb/Qh7ApK7XrvlFdqOoC7B1p7q7NtL3wwk/9pU5Queo9Zt
         75JCrLRAa0kiWct8Ckrj6kAHr+Yx27hIq0oIIMnoPRXnnx+RyQrFgZm2foNivpTc3nLT
         6hztlDm8A5QmOwBmJXKro7bk8CKdgZ4a8GPoa08vAhyYPVCrQ1HIRiQzZLKZIYwt7vvL
         Ljkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594116; x=1798198916;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxcQSmoiCSOihavoZkEc2A1Xq/23IDB0w1KcfAg/+1o=;
        b=cpWuW2SgCsAkQljvjvJclxplz7CvbTqSXKKkjfvbRMTDf6TZ3euXSiMY8yM8aQ179r
         8trIXMUXV03+U2lQ/oDppJ/QNyMW4MouoGeWvsjtN4mnb/iw015fUe54yJMM1oVwSwXy
         uNMh9/lFgzV5TOeJwWi6BCj91rxKC+hyw4MOJTF7KGBiunoGdzQvetFigdzLmmJvjvn6
         fhwUwgCdQch1aYUpAPYkXyem6PY9atdipt3KPagoT30S1egrRYxcm26XZGQZBNZmHccY
         Z+lh5Jb8SvVQusPCZMOXDCx5okUdp7TjZs/iRD5+EkQz0YJtU9dFZ/HPhUj5BU3v6F+I
         UaIA==
X-Gm-Message-State: AB4q+uFwyzZG87PzTu7CJglEJGQh6pn1igI9YPHJIz3MGoZF/6NVf5U8
	sDCFFAC9NZqjdQqijxkZbDosUNpTL2JGYChpjFGBy3q2FIri/X2GkgLamT2xqNuAHQ==
X-Gm-Gg: AZFdTZc17xGRTXJSPr4zmaJi41oJFGO7eeJjoE+RlHaMyRXSKbgM229yEkSRh4s8y7l
	6T9Jq3u/GUl+YTWl8YI7SiB+6JO99xyECeKjMPDVRI5E+xA7FhXk39LalzVhISoib34UbD/H9We
	BsxUUSuyUdAU/i/GqtF0nOq4CQ7z4d+pgzrgl5vgUDAgWPSghrcN+FAG0oRr3NwzEYZ9+wq4ndM
	P/mpV5ryUV641GJDBz+YQxLP8wHStVhwo43+evrToajHshZ2tmFWpAbhEK9COXAYC4eNxUzFhiM
	Khtu2siQBZUe4K9tQgfzSsLTAiLEgJvGezEKsyg38ba1599T+0ny+GawG0rN1X7r96UGjAx8aWO
	b4wK90/QTMytk7YgY4+pG3BBB5L68nuEGwHvV4SEy4u0Af35tRLfIW3JCrNDEA3lMHMPrp6uxvi
	PdGuzXdBV5CmgKKCQ65jt+HZexlyddJPg8mPMk/3afhaUZyaj0LBYJomz3WMWXjd5RnVXXnUObu
	Z5yG+eaigFToF7+KXHqXeNknlY9jIHgTL5y5ADqwG4oJvDEIjQEfaIq7oi+Nv/XzwJlaAP188Vg
	2wZ51+HKpBBySg31W0vqHh6I+9nWub1iRPzFa6p2aKKC707KBKmXuCvlkx9sPQ+6eSyyqo4iflJ
	G0FGaFmCfbfvoQ7lUqifOEtss0956xqYwJGoOc7jxIjY420mZfuZ9u6nsDd7sHkQIzHn9Y3mTaF
	x/RBfOngBGr3YFLPERUczxY11IFKZwUq6cRsW3bhOLYhxo62j9yvy9/Cu7X+VQY6sKvQJZ85hk+
	CCre2FDKoqFJ8c6A177M9HlYZYBMhVB6qPjm73oQR1oEqnrWYrsYM0VE59Y7vWDiYoXTJKqVHHk
	28RYQlBd3KwCPWWoqCen2PbQh5Wdn1gyLv0=
X-Received: by 2002:a17:907:968b:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c56a356a94fmr326400366b.16.1797594116367;
        Fri, 18 Dec 2026 03:41:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm256668566b.25.2026.12.18.03.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:41:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: tactii@gmail.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	andrea.mayer@uniroma2.it,
	justin.iurman@gmail.com,
	aahringo@redhat.com,
	willemb@google.com,
	alexander.duyck@gmail.com
Subject: Re: [PATCH net-next 1/4] ipv6: fix transport header of forwarded GSO packets
Date: Fri, 18 Dec 2026 12:41:55 +0100
Message-ID: <20261218114156.1119567-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261105201309.3182307-2-tactii@gmail.com>
References: <20261105201309.3182307-1-tactii@gmail.com> <20261105201309.3182307-2-tactii@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu,  5 Nov 2026 15:13:06 -0500, Matt Vollrath wrote:
> Before the MTU check, set transport_header from csum_start for
> CHECKSUM_PARTIAL packets without encapsulation.

A tun or packet socket sender sets csum_start itself (the High Sashiko
raised here). I have a variant that walks the extension headers of
every GSO packet instead, and also runs from ip6mr_prepare_xmit(),
which forwards multicast straight from ip6_rcv_core().

> Otherwise, if the
> packet has extension headers, skip them with ipv6_skip_exthdr().

The header lengths come from the sender too. Mine moves the transport
header of a TCP GSO packet only when pskb_may_pull(skb, thoff +
sizeof(struct tcphdr)) succeeds, as skb_gso_transport_seglen() reads
the TCP header in place.

> The Packet Too Big stall dates back to commit fe6cc55f3a9a ("net: ip,
> ipv6: handle gso skbs in forwarding path").

I hit this on a router forwarding TCP with a Destination Options header
and have a selftest, ipv6_fwd_exthdr.sh, that fails on net-next (GSO
drops, and Packet Too Big) and passes with the fix.

Do you plan a v2? Your series also covers seg6, rpl and ioam6, so I
would rather send you the selftest and the ip6mr hunk to fold in than
post a competing series. If not, I will post mine and point at yours.

Julius
