Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884012;
	b=gwZCvK0nov3OodsWNV/moXZHuTaXDEnc6H1+FO0jlEeNwcPSewfFTG08ZTZE3SMPehP2
	 zbzeCQC/cDc9qkc1nO/BU2YZO6jsVXLOvfWCPDspb1SMgk6KQ3bYAprpoJKwO5QF6mZZH
	 cZAmm0tX/1XYeSRhpQ7+ypQA9VChSyCEKQliSx8evNffaE9zjizLQiK8AM/8Sos217TS1
	 g+XWuM5lhrmByrBJirg2DML2xFlMJAu1OM+SZe5gkhazM7SIn2ikMIWFgbK9Gly5093jr
	 wVOe9JhsSY2m3hqoXvSZz2pmyh8HycrX5dXM3z50+gA2ppXgOjH/hcp9s+ZF0Rlk7hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
	b=YV1C48Yxo6P6JYwkivuidQyoVfZG1LnMG2DVBTC9BALCKwiKu1YCyxwhz9z2X8OPIe5Y
	 UrAJQR4CaDi3y6t3LsqKGdvx26mySWZ6RXZlQLRko0NaoF+bXxuCvVCruWxrezPFuyKXD
	 g7MQ0sigZGk2AqgBuNYIECLObXJQzk2C7dDpiekfATBJKYXMZqZljSzHg7b+9PsRSRqRh
	 qxOqKSOXaDW4m9nrob0uoRT8Qjw/ewEePtK5gjEBr3xm5nzSTOZ1+6XiIcoeI//rYGCl+
	 J+OBJxDiFJbu01ukuFfpsZCBHkPcbd0sxjH32DiVIKf9FBx1yZpdJD3E/B+ENW5LSHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2VDcYKM;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937FD606A688
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937FD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2VDcYKM
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso10787155e9.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798884010; x=1799488810; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
        b=Z2VDcYKMwSK8f67bqbtN1ZaH7xULtSLMRaWKPs30qz/vlfcL5pB+CREZxxUEph21uH
         c1GXTwtmF06l9D0kyC3AlbcCSqgJEYg8HngxOHHTE3ilr47PWNsqg/tGlmmOKD35X4s8
         iCGP/Z6DWKXojKSC0Yqwvje54TYWQdqWFym/yAqBMCaGJDLdUjgfXQ64mUxF+OSVPhad
         mfmm+fGItsXidroRkFigLSUN+IjdwLgUm19T9+iTUcHcZ6ibDe2IJPWkx0VjjXRkBs9y
         0I4h1D/t7PRqAu0YG8gkFfKro5LuWYdSAnhppkDKYLh3xAky10zN1Kod7n1nTTpuL9jM
         hK1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798884010; x=1799488810;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
        b=EPZOdk/h8Y+aeAPmtla6DAyObEfXIN0pfdbbWtr8g7smrUh0Oct8ohpfO73mHeLgLT
         f6I1aAiabIVyIeRwTQhKFH9V31IXOqShTSO6JRDdDiiXNUnqNF1/Pjpe4iGrCP/X1wrn
         Cey6qghD3SFRVflrcXtiAabkTa+bt8jdj1PDH1YDBUORyDOZcN/fXlvKpslsKbZeLBlT
         mnAaVdq/tvy7LFGo30QryodfaIszICJSaL8T634Si/O8zth/gnAmQzQghtKkBG9qfTUp
         qaSiQlDN3NR5/KJ/V4oflMDyXM4mgv0DGSHIxyw7j6XSRPBlAXlVD8VdCkg3o/GCWg5I
         Njjw==
X-Forwarded-Encrypted: i=1; AL+hErE2sDZlg4JVbXZg6Ccq6ln+q3ihB5F4PnaOiPt1orCdQlpxXFudfRlh8La9y/dzzVW20JBaKow=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB90VnxhkEbWSzLOUVgGpF6O1MFKmwdZisv3gHFZk5rQQumML2
	6wRiUvBqPwV5HzGY/v4vD8+yHGsAT4mSfkGhzKT4PTMn3TVZ4PV0Yf6l
X-Gm-Gg: AZFdTZfidB3RxA/jX6purKsOdngvYh7WSv02jpjzzeeQfjyy+ZZoaZvZWB7FveFjsNm
	4EGS+JIbHkLs0zC7AzBRlWNExhLNmqfO1TZxrfTsh0aO8KO3pw+rsiI2P0oB2OvoiXsEGy6YWvX
	HNjANJNp1leAFki8w6DT+wCbcIWLZDmBVKH7K/Kcwb457AdgSWcURLTMMNZRQ9yvnNX3fhwiRjF
	2e1VdG2fKeR4id/Cp7kG6vgbjy/6NTCaXLJGSB28tk67ntRm4TDWTNavsYXqULqot0OLwVzAa09
	+mXJLd3sO9dNa1ydh+ZOx979uzD8zwy56TkqlC34nkJQU6fMHpVCusd+qXrmY9qWYNlJkNE041M
	C6Guk062G3fvKbecEr3FGaavSSDzOdurGLgaKwD3eYMTl/HZWHSl+RxyZi4aNBFVYAW7+gKNtUQ
	WUhUk0mcceMZ0du8hk7DMDWMhkHBZ9vzMS1ZyPdywy0mqCQ3m3ISYJ9Tsn1t1VUoYQawOzsrLHz
	qrz1Lz+ECD23N55T3P4dJGrW+mji6lzKeL/fdntir0VZ3RuasZIt6uYX+7xhIfoYX+E0MHEXlbq
	gOl//SqwSHCfkZWN+zvFtcXwjtPZtOfUEXyd/hDah/JVUur2goiYfI29rcRmJkWyrh9jidUl67N
	BAvVBiUB2cwpYMjLaobr0E0lQNNrSTZR4L+hbVmaFg+TR0w0KsjJaC2dlJRP2G4iIjhW1ZGnDjt
	EtqvdcfGn25ygU1eGhdCddg4qwFgAV0EClseElie1zOz2Po8Kt/D1BQ6NCUlB8PnTYBuTJ4W5OV
	D2ODEqTrR8=
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr597661035e9.19.1798884009690;
        Sat, 02 Jan 2027 02:00:09 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm738673645e9.0.2027.01.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:00:09 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH nf-next v12 2/3] netfilter: flowtable: tear down direct xmit flows when the fdb
 entry moves
In-Reply-To: <20261219112730.2589380-3-julius@bairaktaris.de>
References:
 <20261219112730.2589380-1-julius@bairaktaris.de> <20261219112730.2589380-3-julius@bairaktaris.de>
Date: Sat, 02 Jan 2027 10:00:06 -0000
Message-ID: <179888400620.1755449.10832139705729911704@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

On Sat, Dec 19, 2026, Julius Bairaktaris wrote:
> A direct xmit flow that reaches a bridge port keeps sending to that port
> when the host moves to another port of the bridge, and packets from the
> other side keep the flow from timing out.

I ran into this on a WE826-T2 router (MT7620) and tested the series
there, with the software flowtable and with hardware offload.

The kernel is 52ea7895c537 (mainline, 7.5 merge window), not the nf-next
base you used. On top of it are out-of-tree MT7620 Ethernet, switch and
PPE drivers, a few debug prints in nf_flow_table, Pablo's v15 3/4 and
this series. I had to merge the context of v15 3/4 in
nf_flow_queue_xmit4() and nf_flow_queue_xmit6() by hand.

Setup: lan1 and lan2 in one bridge without VLANs, the router address on
the bridge, a flowtable on lan1, lan2 and the WAN port. A station sends
and receives a routed IPv4 UDP flow, 100 packets per second each way.
It leaves lan1, appears on lan2 with the same MAC and IP address, and
goes on with the same ports for 40 seconds. lan1 keeps its link.

Packets from the WAN side that the station gets on lan2 in these 40
seconds, out of about 4000 sent, the same in both runs of each case:

                        without         with
  hardware offload      0               4000
  software flowtable    0               4000
  no flowtable          4000            4001

"without" is the same tree without v15 3/4 and without this series.

With hardware offload the PPE entry towards the station points to lan1
before the move and to lan2 four seconds after the station is back. The
entry for lan1 is gone by then.

I cannot say how fast the flow is torn down. My setup needs 2.3 to 3.2
seconds to move the station, and the traffic was already back when it
sent its first UDP packet from lan2.

kmemleak found nothing. The log has two warnings, in
mtk_flow_offload_replace() and at kernel/softirq.c:453. I saw both on
this board before I applied the series.

Not tested: IPv6, TCP and NAT during the move, VLANs, two bridges, a
port that stops forwarding (patch 1 was applied, but nothing here
exercises it), and the selftest from patch 3.

The tests were scripted and run with the help of an AI assistant
(Claude); I reviewed the results.

Tested-by: Gleb Pesin <dormancygrace@gmail.com> # MT7620, software and PPE flowtable, IPv4 UDP
