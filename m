Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476037;
	b=3Id61axrx6P5p2OZFoNy0kwBF7W8SJeELogik1IfVxvAofBB6GXK1Cemea/S70MxOMte
	 BIEvtvaF/lKQuI1z4PE7lSJgxgw+6QsWHEwe2FAyOfEZVYANzGAtZDwHqgULzU8ifOxlL
	 tPy9WVRI/DBKXy74+7/iQWAFAV9yrByCHUR2Egptm0A8iZSd2nv7m3RIkuf730fjkU4Xv
	 /NsT6zbnRBS3mxr1TlRvZwvNAMS42HdtoTNEE1LNQYcF8FOY8oIOBw7yqaz/3Du94yOxv
	 5viTZCpsc33qe8wugrmroDCg1b8sqJ5D2CIeyHABIxvB1DFViABBn4Ly2HfqMmXbQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=PBswNXvhoQn+UNjpBGXrmftyWTvw6d7xzmEPoItGzHpi6Y5AQfpPFBy2peFKavtFh+YM
	 /LpAoLgjwpBzFuhkhmxs0U1avJXhv8p/0WvpTP4BhmE51cM7E51PHRQDROMVdLgbOgeAp
	 KfGj2t6mIhUgJQY1xVjHsBRuEtG8AFWilH6ifKqUvLxmLG3hitKqLIE9Ucj+Mj5EeoHUA
	 sIVN+gSpdtW0Zj2vRJTLTzVatCn9g9GvJCHkXk4nIM1IL1n2Wg0jTd5igEPSu/65j2O9v
	 WzTXzU+n7YYKrJSFU0DrxQEwUom6pLxRFHMfrZHbt4KaEhTV78YbmuOmrf7jb86a82Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b54P54Cj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E034606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b54P54Cj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF3E1F000DB;
	Mon, 28 Dec 2026 16:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476036;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b54P54CjLxr1yI3SQCrLOg+u0nsXv+YoWlsrwYs12l4w5JZdBkgZYa0vmcflswC0+
	 F2xNi15cWd51/1DDFWTNfp58+OUZzn+RjpFe+Ln1NDZEz1+ji8ru9JLU4UilRfHP6/
	 0Lu9e9LqQ3br3yZnY2veYvmETgcjb0brE6oYzF2lT6AHow4CPGbWW5h9/oZsChwPX1
	 r7oEdzo5wCIPZmeXIa0F1oqpCi9vILSf+P/zwANTWgMtnK2Ob+q4y8y8FWHEn86nah
	 VWpR0xFwqYqEzr3Jv7AtI4iOCrGel2yAgRpqKEaOPBGu4B7Ylm2OA6HiLwP1/bGQ5U
	 Sm8Dj3Ypt9d5g==
From: netdev-bot+sinfo@kernel.org
To: Haoxiang Lin <1328216639@qq.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>
Subject: 
 Re: [PATCH net] ip6_tunnel: validate inner protocol before copying DSCP
Date: Mon, 28 Dec 2026 16:40:35 +0000
Message-ID: <179847603551.3287.527433757383935357@kernel.org>
In-Reply-To: <tencent_EDDB8B52D7789EE4DFC50F8F36CCEDBF6107@qq.com>
References: <tencent_EDDB8B52D7789EE4DFC50F8F36CCEDBF6107@qq.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
