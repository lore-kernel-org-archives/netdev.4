Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283318;
	b=FoABq2yiXxLbtPhKzQgjDmsX0VGZX8dwk4T7D/jM9+1LX98UcmYf+d0ikNKrKtL1xstf
	 9qiw4Y8GBTGnbadclFs0sKcv0FaaHYROXgRSVCMqN8okWUl/gaFMRxCtTeMD+Okx33wVE
	 sXoqAdih41LSgRueCZS1jHgiYZUvzTrkrEp2a8fJQUns4h/VIKyD27y1Xuxs3+KgTN0RC
	 nwqzX7wRU4z8fBY4h9KYbkI0tjQSlZEyrx31TnSSkoiKUoa9K5g1Ig7yrUG7fLTet8r40
	 06Bq0xUWvFoZopesBECcAplbtn8dfaS9wvI2qAM8nxhndh5OEt4hUXwJOwMeXUkVB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
	b=QmfTLplOUMUYF89j8OSv1o5WlWNhNfXMaBx+TRhUsC55bWxB0S8OCeAoa4572YFSJ9hu
	 1OUkDeD4YkollSMw0+lk/JeBigyMHd7KGAU0uNBPR2A5OtsUSJMN9+DG1qaQXY9W3fqJk
	 N3D1e4mz2cKYfdAuMlwC6jLipYxJOER6u5WAEe2cA/K6NoMMH5GgyzAUQo5KiX4g4MSpa
	 YwQaFrm5zKcXvY7gGVEpQLHS+xs5glzl03zcCRH87QfFc3hnqyrL1GFkcOYUmStbGO1Vg
	 CMuCQtUFg73QvLXTqVLARQxJr/RMfQzUq4xBFBpiyl3r1jx6Ex8L2tpk9Ki2wEUGifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=yjI7eH4J;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A10606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A10606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=yjI7eH4J
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so5567693eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283317; x=1797888117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
        b=yjI7eH4JFjk+rP0naVV1tJ/kmwRYEP7hQcLIFoRoZOKjuwYcmGxUos3NEqEY64++Gy
         5fynDD1vpaOjgKJ4YDXPGFyQM778ujO9uejWgibrgYwVzdi0925T3nugGAEHLn38sYVj
         x7/g0Cy5rTiwOLG8H53OLzlFyzn1Uu5FnDkNOvkWIHasPhY3hkFRcP9E0ujyYjG0nBLM
         XQBkhI1uyDIrV/t5nEKEtKlnuwrLptKtvC8HjcvdWQ0AOS6WME/N4o/65KsT12KFTHeq
         c4LUN4dIh59HR5VSHOtoR6hI/V2wTyDiZAMC05CeMugTieZAWbU+qDYJjHkMU0rGUgN9
         HqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283317; x=1797888117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
        b=emClsU/XR7IZAJtzdnPFZFnHTiryZPnkghmfNZfSIRoEMs8YZSmaQVThJ3iBpV1CoX
         lVdp5uKP24itp5B2BqqUSPAObpmKsTJqy/dx+//xHK/yVAIrEz6NSa/1yXX7273853AX
         F8klVthhVJ9aVUS/76QG7bCDezNqg6M8mDO5IVDgJmVmVBvdwUGSzWyqdjiAaTW1uyOT
         jOecXNXUn5m3QUpE2YeBsAb5qY7PJe2/k49Zibbn5W5KoQ8Fyvv53CxwGbXGd6fJwTyw
         kkbyRM0jLINS5O9TrWEPKUhlU4y1+cEDZBauPuHNtzUaNoA37+vnEjo7kJDO7LNnAnEQ
         kuZw==
X-Forwarded-Encrypted: i=1; AL+hErHtv42oZjMSpEcWoJ9vi3HrWaZdMd4Jp0Msg/K3/eUSqHqHIGdm/JZsyA+K77yKSdU/r1SzyvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTRZFoETO4CYtHAAtmJhOBRnXNeHwX7tDg+bfmSIl6IwQi2JVo
	MHj/1wkcxaBSg05lEsiDIxqt/brNhZWs+tYKBGkBOx7eREhtxqp+WWMJZJ+VB0J/v30=
X-Gm-Gg: AZFdTZeSvEr9hjT+bTd/V59V2FTtKZ4b0w5SBFSDXOU69OBibpMtAwcS70LsekY/mSb
	AZoMVnS3svudg4Nh9NB/AdFJ7nRdD53dcJsSddNG6kBsT38anSz8qalKLJN8wLCGyHXY+T+pA+m
	UpngbqS4Lj/DsRN3APEuR0tlgjSC0KsigcV6PHHLsbBwo+CRm3RuNrbTSuVOfLqBkdmGbUdqNOE
	yNyIeTCF9jMUQ+TWWgRj+4eB3yC2fKg8efeinMAb832adUM8JCl5Jfgf0u7c2wJV0ELUCaGqlfF
	bbTOjFQuCK9zRjZsaI/tGpQD92Y2eulPdUHglBgDdODwkjZc3bpCTWiyJftjaqV7melT16BW3dh
	qyEAi6pkSDrJDEmOY1Fg5STl7gT51EuwNKWbeTWX5ndB4eVoP4VD5+B2IjuUyReEasVX1T5XP6L
	6OtbafG32x0QZwGu/WGdo1x5ujtY8XjAGx/N0wHsjdfvT0zsXEtG0OTbT8/lqakXs1Z35rFZ56Q
	SePBkBvV3wyWnS+HiPE1uAoSxVB2qsb/8s3une5MUzOjxhjDuwQPBZ4fNIAcXwCacwHOxPR433c
	I6OR8Adb0YW2gXGT7O9GFwbKcCBmWbtkOT8GJYXzHKl4LMJno6aL5o77+tYFrrV870OIxcCk55b
	BR5FvzOxtUy92X/x0GMo7bnBPYL0=
X-Received: by 2002:a05:7301:688a:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389f642580bmr10661056eec.33.1797283317341;
        Mon, 14 Dec 2026 13:21:57 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm27668427eec.9.2026.12.14.13.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:21:56 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: willemb@google.com
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net-next v6 00/12] amt: add an IPv6 outer transport
Date: Mon, 14 Dec 2026 21:21:53 +0000
Message-ID: <20261214212154.1957608-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.24374502a8ce6@google.com>
References: <20261202043200.286260-1-omar@blockcast.net> <willemb.24374502a8ce6@google.com>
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

On Thu, 10 Dec 2026 22:20:16 -0500, Willem de Bruijn wrote:
> Please fix the shellcheck errors in the new amt_v6.sh and amt_gw_v6.sh
> selftests and address or respond to the two Sashiko Medium findings on
> Patches 5 and 7 [...] in v7.

Thanks, v7 will do all three.

shellcheck: I saw no error-severity findings, but warnings (SC2154 for
ksft_fail and ksft_skip, SC2034 for an unused loop variable and RET) and
notes (SC1091, SC2317, SC2016, SC2153). v7 fixes the loop variables and
silences the rest where the cause is the sourced lib.sh or a function
reached by trap or slowwait, with a "source=lib.sh" directive and
disables that give a reason, as other net selftests do. Both scripts are
clean at default severity on shellcheck 0.9.0 and 0.11.0 in my tree.

5/12: the DF=0 case is a real gap against RFC 7450 s5.3.3.6.2.1, and v7
will fix it in code. An IPv4 payload above the tunnel MTU with DF clear
will be fragmented to it before it is encapsulated, on each tunnel's own
copy, and every fragment is one Multicast Data message. One with DF set,
IP options or GSO stays dropped. amt_v6.sh gets a case for each DF value.

7/12: dropped on purpose. The Discovery and Request pass no netdev, so
they stay out of tx_packets and tx_bytes as for IPv4, and
udp_tunnel6_xmit_skb() returns void, so a drop after it cannot be counted
in tx_errors. v7 adds a comment at the call.

The Sashiko Lows from v6 that were correct are in v7 as well: the 3/12
and 8/12 messages, a comment on amt_udp_xmit()'s dscp, the 5/12 drop
reason sentence, and two 11/12 test nits.
