Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828619;
	b=TtoqxBL/+XINhaXRV688rJE5akxaOrGXqavcjrEwIlMLZJyPKGuGOOv7UhwGUJY48NqN
	 H+vQZY4bG60HR/bxgF8HGKiZ8o5phXOUVO11lkvuhAnywfurs4O6GQoaGdQgFS3iqAQg/
	 c6tnf7sun3tsdzE126wvT3nqwsRE8KbSeLc5F4huxN7RLkbJUVIeYQvTm0GYJRR+y+xiY
	 dZYNEPBTgzARC0OXp/8lhWa4axtmTUmU0W5sSjria0TyNCvytMfoBp5AHIQfBMqpQGJeE
	 qEydOwWeGQVqqHIV342vXwLdoKI/HJr0gEDZKdG8ClgXmG2itMJNe614uXs3KFukfEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828619;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S1zeU4OAY0bDnlTSBwjR4KSCF8pxqQyV0t75xooTotk=;
	b=Nnpo0gsrjrJpwHF3XyVxm/1dB9P9OIIobqdxOJqNCaDrwXPebOa3lZK5P7zlf/1A7LNF
	 jFzPQWOdRJkSbcMDt9g2TcikpAjpzkjQGoLJNIcNT8ddKMHmmEzG4u9xhXWhC7N9wFUZW
	 YUFOF8O1Jl00fuTdqwGwl3sY5zmreOKkUoRhwSCfbjEnqXt0AldfdxRQwOvoJhqygVorx
	 QPCWTbfFpfEKmTS3T0uPDGc1Qlu3sEN3WSCUoB7yV/+CryEU6NikUOR296e7/i7gkQUCW
	 pX77d9Da/ufSteU8keYV3hgEkeHQLu5utlnyHn9Y13KhFqqcIEIga0dMrTtiBBZuaUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MRmV2iSH;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48406606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48406606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MRmV2iSH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796828614; bh=S1zeU4OAY0bDnlTSBwjR4KSCF8pxqQyV0t75xooTotk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MRmV2iSHGFfi/5T5XKvMRpbDn2W6fCrDeDE6bFNCu3ZJT4fhJr3uW5tgf+t9N6HXC
	 i96W2ACDvs5B3kG3GxnXMw5oYnEAZ/3VK6mazsl8xP7SgeDQZe8k4MjxgkGTNuxP85
	 EOodCe/poyQ7Vb0ElxMJfzO8dyqwZwlfcVd/sHNM=
Received: from time-VMware-Virtual-Platform.localdomain ([121.231.158.39])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id E011034; Wed, 09 Dec 2026 23:03:32 +0800
X-QQ-mid: xmsmtpt1796828612tp03k8sxx
Message-ID: <tencent_7D5C6320E1BE7F35CD9D8BB1F7EB1AB0DB07@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XBHdPnZGasBl2ZSZetKxbKciTYFs3j/SZ71bWR4Zm1LUBzkQ23S
	 RLBJSERxNIAKBceCArxAphcNDYhttPBmYUu2NEsZeZdwIE41PLAzzSpMEsNGyAdVfb1n3KAflNNL
	 gfAduxxblYoP7HpbBo4QNJulFwfZgGUo8Z605n560E/2AFr7Ssw2/MWjOmgYj4NBuAyE3LFOd4QN
	 yzaQqElN+QpEqC92Q1c68iMrHrTEGGf8dogE0S0BWzlfPDTNlxlx7OeISSmbqOgzd1PDa/i0wWlU
	 J4vnvvlUGU2hPEYRsPNa0J1J61J1TnTTp6ro6gqoysWHKU3SZaQXKWNyIDe8ehh9Mx0rePTZCDLw
	 iaz2IAd0R8RUpFK7wKiC8F5wU53Ihkzvfu9oI/QhC9kQ3x8to94u2d+EyeiphqQzAk+OuRTrL1W9
	 IgsRTzSjXQnsmRRVZIq5zow58kzXS3EP5vay9wxkOcTnvCovWA7+nuAuGZOIlrt44O7TSqUc3d0Y
	 v5RT9eAqzWf1f4cHSjjRMD17PAMJ9UgEUeER1WtASjcjJpRMDo/o0B5vj8VW1WiQJJ8IhyR6dx3V
	 bF8MpDsF1l26SXyciWTwIT1HkEWnv0cthnLIfnpT9RpJubiXuXvAHpCUclp7Pxs4Ks3sR2tUixq5
	 8iTKTFbqf7fSxUfhwTtKuxwRSevPZy7kte6t7mDtZBdyZuizFl1m4wo6Z/glglUaAgTuHbytruSF
	 L64ev2JSDilXRwY56hjw5dbxw9gOr7ja3osEcNKoZgntoMhVQpPYzqVqqBbuzbetMetD+xD2lwrS
	 ix5XekAk1vzacI0z4FqOwyrEIOcmV4eDFsIUlhiQn5ISG/uwWKf+Q/DD4rTP6QC4mlTfoFqSFbX6
	 K6LhtNkAIJ2rjX+jMkfRTzgPzKHIW/N0Ryoh9bhz5bdVfo3awE1g2qxHLLetOERA1d4YyCgZ3Aqx
	 tp1BXHUbeuh/S3FCkfBQ3nmQpnIQeQmuvI7Mmc+5cbgYHaipQrSuZzgyY56VaCGTDxlwdVd3o=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Dai Wenjie <3596417740@qq.com>
To: Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH] ipv6: reject datagrams that leave no room past the fragment header
Date: Wed,  9 Dec 2026 23:03:31 +0800
X-OQ-MSGID: <20261209150331.3901-1-3596417740@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202150549.GA36956@horms.kernel.org>
References: <20261202150549.GA36956@horms.kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Simon, Sashiko,

thanks for the review. All three findings are legitimate; I am preparing a v2.

[High] mtu - fragheaderlen in [1,7]

Confirmed. ((mtu - fragheaderlen) & ~7) is zero there, so maxfraglen becomes
fragheaderlen - 8, and for a caller reaching the clamp with cork->length > mtu
the condition degenerates to "datalen > 0xfffffff8", which is never true. The
clamp - and the check inside it - is skipped, so the v1 patch does not cover
that window.

I could not reach it from UDP (headersize + transhdrlen > mtu rejects it, as
transhdrlen is 8 and the window is at most 7 bytes wide) nor from a raw IPv6
socket (the accumulated length is held at or below mtu - headersize, i.e. the
window width; the second 4-byte MSG_MORE send already gets EMSGSIZE).
l2tp_ip6_sendmsg() passes transhdrlen = 4 and is not covered by that dontfrag
limitation, so I cannot rule it out.

v2 moves the check out of the clamp:

    if (maxfraglen < fragheaderlen) {
        err = -EMSGSIZE;
        goto error;
    }

It stays strict so that maxfraglen == fragheaderlen, the geometry of a
datagram that exactly fills mtu and is never clamped, keeps working.

[Medium] stricter than the non-paged path

The condition is the same one the non-paged path needs (copy >= 0), but it
now triggers earlier and returns -EMSGSIZE where the old code fell through to
"copy < 0" and returned -EINVAL. User-visible; v2 documents it.

[Medium] "The non-paged path is not affected"

Only true for transhdrlen > 0. With transhdrlen == 0 (rawv6_sendmsg) copy is
datalen - 0 - 0 - 0 = 0, not negative, so the loop is reachable there too.
v2 corrects the description and the new check covers both paths.

[Low] goto error vs goto emsgsize

emsgsize: is inside the pre-loop maxnonfragsize check and returns without
undoing cork->length += length; the rejection point is after that increment,
so error: is the right label, as the existing copy < 0 path does.

v2 to follow once built and tested.

Thanks,
Dai Wenjie

pw-bot: cr

