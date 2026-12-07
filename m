Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637235;
	b=X67WeorknQI2o92rMWoSlcdJWP7IQANMnmFUVJ85qHJzhUuNQOuHQn21l0LyJs1NuCzg
	 hHKdpwd3puvqn+BunTbrPhjDQteESnyIYMLdiUaWBrEO1hTrDKyVdwdu56SfeEl1at6k4
	 0yIS3sIDSd1hnqgeui3/bLMBXUNTlbnZrm9XrQl9bWGtD7YhLzZ4oBMHtYB6I5UcjB1Lu
	 vZW6S1/cGjdspx0dBs3mupXs3M/wI5buZn/cP/XOOwEUP3oSLpdP15fHyA/4bvBgu+Iyw
	 u+6rGTg/aDsQ+cdj7iB8HaLuNd9ONX3c4Jam92S5rzXPbuAXnWwtSToqR6bGDNKpxLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=00RjpA+eEvJC2RMKqYaCWcaCAxEC72HAaLZ/0bOniJw=;
	b=N/ZFqzykla5d/zaiADhQuJDZa8fshSqLI0SiZyeMmfDNsT7EQBhHA9nCqVGIhylxnM6R
	 UGRbFvc9ynJpouIWL5vOQik33jMn6ruxFShPb8A5SxTQENO6Di+8gqT7IbuJNCK9Pp+PJ
	 64k2FcV/mHupM3mP8b9PdH6htpowW3PJz44DkmQzOcovZ7GM1H5bdevycRvqXdiaXMWmq
	 Ipoy9BxKs0V9Y2F2U5JVzXXpiFjn+ktcOUwnrpunXKyA36Jtz+hm40+GQmFUILotvHnxt
	 xeyN7TyCN6ouog+KY44Tk4pr0pJkiGdC9/w1s3VNHjYoukrRdRqa4L1u+bpRLR4P9CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1ue8J9t;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE41606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE41606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1ue8J9t
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e1b9f9so594045e9.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637233; x=1797242033; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=00RjpA+eEvJC2RMKqYaCWcaCAxEC72HAaLZ/0bOniJw=;
        b=B1ue8J9twrNv/WSBzkv5zQanHYlrhdVcJAZQ1KcmYxgm47cb5wH1n8AEs5JqbVsYMk
         qOa3C5E7IVModOzNGiev2PCA/xsBqytPFWH9WSKMjMI3IpNn4hH/FLFANEORxYFQuFcE
         wmzvoUf/w9M/f3JFclHu8+58nVHKTkaI62YuDQEnbWUTtRp9KKH1hV6y1+tNCmNToVGw
         sjmClENYLSOQ8T4ehiCfEgOen40NEDfm2j73rqFqH6ZzARzTNczXwTeCOwOonpLdhBnJ
         +r1hv/VoZqgnf3UuTY3wDogW60yq7qH+pxVdNxy87ui4XhuTJXZywFDSLBntGUyFn74p
         tL8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637233; x=1797242033;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00RjpA+eEvJC2RMKqYaCWcaCAxEC72HAaLZ/0bOniJw=;
        b=T/QdmmXAYWUUVzc0RZclWX7Sm7YDlVboK+x3/bQ/5kAiNxiddu/ZmunE73xF614kZB
         ddWZJdp6BpcC89OW+KGsZQtPwbUAWZNwoG6gRihYPT95/HcclTGnw1gCLp2YgYfUHPLt
         e1yorD47SOL3Eu9qh1BvdZisCdoHs/6FHAv/L5RDKRtdU7hcVCd8VaLn1MRZFziBT4Hw
         m4N3//Gk0SZqKtcIAxXkyR510G4RTRhCs0LlD7HGo8z9/uHuBGQhZjcbzMOimj1G/9yQ
         NdnchUF+iDhy4WQiFyCMQchK3qDTnq2YmgPrKv0gOZLY+3iNMFIWOQkkxkfaYmG6qckd
         hpmQ==
X-Forwarded-Encrypted: i=1; AL+hErE5YpGaxv3X4O03aql1CBnK+rqr1Jv14LI0psNZTQsHBW7W5LEe3OBUELLE/A4LERzw/Qjfink=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XNjn4H7K+5AzgpWwUMtNWs4eU98U9RfxFWmtg4YcC8HRiqoo4
	OkVhvRfUIuW5GEXa7PKaOey+5u2kdMpvFVFRWNyqtUT9Nmkba2T1Tejp
X-Gm-Gg: AZFdTZcrmkkmavXkKq83pI3iPWV/M4g7fyc7UxorzOShAKxsO8WzGuVYREiFT65kg2m
	dNI5XWmOilRle1KvRlqdFXJMqVKx3AMmbmxmK/MUFBOtSpwrggWXLcuu0dKX7NbB+DaJ4FQJcHe
	83EpexgchRCdBfv7AAslSkuRtZlqUWcMUjJIVp6CXqTIiI6wJETbpnX40IdgnwGEVt9rrWRyobd
	MFz/Nns9iNbbUkdk1yttvcyStvfSpat9v3qY10/1uz1pIMoWvfLhVjAlmuOgVWkBY1nHg5Ih9rV
	TUN9GLPrvSsdS+gjaVDMqgFMcfyhZP8LfB9LX27r4CehxJbZa2y6UU1iK0k4cAWinZadvbd3QSA
	iVb3jix1KxpWxKNh6Dg5Tk7/pm2ocJ/HZbx3c4/4U0nq50uXarfi1KUdR/2j6AmGoAcGcCc5fPG
	dz9OrjyyJ7xHnFZ2yjoACRSgLS2W4gjocyI9PX5/YAjRzDz5t2JIj8dW5IX6UIFj94PNklGZ5ac
	/I8GSRA/k55tkpC1spJRjCpDgNAt8AY2NhRHammKEzjsvJYqKkNny5FnhCseGYwk2QLoSTr6dUY
	NXWEbu4mDcR0yCNN48vk
X-Received: by 2002:a05:600c:4754:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bbf10aa453mr146503735e9.2.1796637232879;
        Mon, 07 Dec 2026 01:53:52 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:9a7e:f3cf:f681:8e3a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm173148915e9.2.2026.12.07.01.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:53:52 -0800 (PST)
Date: Mon, 7 Dec 2026 11:53:49 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: andrew@lunn.ch, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, alvin.sipraga@analog.com, sdf.kernel@gmail.com, 
	linusw@kernel.org, florian.fainelli@broadcom.com, f.fainelli@gmail.com, 
	paweldembicki@gmail.com, tobias@waldekranz.com, daniel@makrotopia.org, 
	linux@armlinux.org.uk, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Message-ID: <axZ3u564gg6VdjZN@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
 <axWZAlNxFFH4Vko6@skbuf>
 <20261206230910.647001-1-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206230910.647001-1-julius@bairaktaris.de>

On Mon, Dec 07, 2026 at 12:09:10AM +0100, Julius Bairaktaris wrote:
> On Sun, Dec 06, 2026 at 07:19:57PM +0200, Vladimir Oltean wrote:
> > What problem are you really trying to solve here? What made you write
> > these patches?
> 
> While working with an LLM on a tag_8021q tagger for qca8k in OpenWrt,
> I had it review the bridge number code that tag_8021q relies on, and
> that review and the ones of v1 and v2 flagged these. I reproduced them
> with dsa_loop in QEMU.
> 
> Julius

OK, so it sounds like the LLM used you to write these patches, rather
than the other way around.

You can absolutely ignore LLM produced feedback if it is irrelevant to
what you're trying to do. In fact I even prefer you to ignore it, if the
alternative is to produce a soup of words that reviewers will have to
untangle.

There are a gazillion problems in this world, but as a general rule of
thumb, if it's an LLM that pointed you to them rather than they having
real world impact, direct all such patches to net-next. dsa_loop is not
a real world driver and may also be used non-real-world conditions.

Also, the stable kernel (to which 'net' patches will be backported) is
supposed to be stable, so changing the locking scheme of a framework is
a major decision and the justification must be strong as well. Please
consider updating Documentation/networking/dsa/dsa.rst with the locking
rules you want to propose, explain why they're this way, and please
hand-type that part. It's not that I'm anti-AI (I'm not), but it's the
one thing I can ask to ensure that I'm not the first human reading it.
