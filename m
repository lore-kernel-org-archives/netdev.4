Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961521;
	b=LDa0fpD71zfWdhQhYzcZhJpJL9whlTJkHTdBgHxA3cGuhXy5j0G1u4HJ5PvQsrW3dqtJ
	 VDbk9vVtcGDc5xoN21GXxEppKUm+uLbi3+PwvpORK7z8e62PjmcoRoFhRn2nUTpejbvte
	 O3kN4bFIjN+J7t9u1gH6O8Se5ibRkRwIes/6bLItk1NqRVl/8MWDvThmhunTTiMD+n84O
	 aqitPe4s/a4GPauW6dlVI9ElnV30N2WzfhW06GQ5Bi44UKGSF0nj64mPty+U2YPFf2zBU
	 Sn/PIQ2TRLCOpgIa/tGC/okFZtnhwwERzYrMgVElibLkBrVbleG39J/n+/iQzbOc/Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
	b=ycpFXJLYFyB3vBgSomZBDFJjLhKBmlJYQM5qa6NdGkpCBN2cZ3ZtBJk0P2bDXvPH03sH
	 O+tJLeJTXCKUaKAYu5Zkj6DV+KLQcdFOoLmPD5JFiz9Wn8Kkt0g0X0tMhxKnHvAYfl4kB
	 FxXNJ78mCmBGbidu5MTG+0V7A7HzFHsnSu5GW3NV5WFHuuY3vgBABe2rL9TSJfsaWytvV
	 OUDEIKb1bjEdGesUE12Y8mAoXATQcXDiwjH/gBXrbv8/x/bHlj2GA6VClGKmPqQT+Y7W1
	 /Eur3XsBBtR8joAC8yfRnXUMIIkk8QhGSrIgEXym78JpNQj8rCcU/4sqeiNjkwLT/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQr0npFo;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914C2606A336
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914C2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQr0npFo
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso322523e87.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961520; x=1797566320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
        b=DQr0npFoe6qRZqAj3TxCRo35W/WvVCzdlYxzc/oAkFE4qKqXs0iVdfhKfV0H40dwDH
         /rSAxhQXQADrC36VRhoXWZqqTXn1cNYns10zocFkmTNVHavLpgS0EuVVAot1aLa2wjTE
         /3HroKo+8gu+Tn1DnlGiFMy6wbCMhEfj/dpXw22c5o6m40dVqC91NlmcS4JD9EleRjIw
         zVDreWaAHoLCZ8Ycvmou75F+xbQ8s79vTw3VFhlvJIyprXk+JveQUMIV+agZRKbvhUvD
         amtWDdT/kRZRc4QOwItI0brCl0MAzCBJdWKnX8NVCBzT93vJ3TXiuHCqZjlP7ar0AJoo
         NsQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961520; x=1797566320;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GtG0myY/Lxwy4cJRe8uJdGigtgYa6Hi4gLQlZfmZ5k=;
        b=O8CQRRkItbBc1rU0q3/kaJfmYPh/XxmpD5/z39ldh5tUeJgXvwRAar2AWX7MlWy18s
         yNelobAlytCmWhH/CnAz/Kpkig475JkViGsFOL7PzzgKyM7oKehbrskvkr5TeCRGr6v7
         HtWL4mxwNoO0ioP4Z2xcB9wub1Mv6wV205GTPDa7mKmqDUCmLL2UrYusw8cWo6noE3Za
         goe5NyuRyFLAvyHvfsgsXtRXMBvO849HcTUwt7JPq6me1pzxVtkIVPf0GwyPEiV5JHO3
         ttZH3tEoo+83DmsSVCckZQ1Yl5qTgFEixTjudkFD9/zya89yZKttGQBfstS+7RymHDYp
         uk6A==
X-Gm-Message-State: AB4q+uGoGVovjxG32vMMPo0+1UFI7zhTLKVZKnt+24RVtBGECkbdjFal
	Z15Nybwn+tkIzGAWD28UZnYObXwUyvCBzfzUYFdiOscCQVkIatC2wWml
X-Gm-Gg: AZFdTZfjXFtoObL3EmEEgLU67o2wPnmQCFB9qiBGbt8Xpw33Zq24vOsFJi+FQokU91L
	qKRKvO2gGSQZ9qSvQOgMd/ljNn5dIW8G3COvI8QVKvGQXPpaa0NDF4VGrFWOySaLKGIv45NnKpu
	WJN21yznEE9YD5PYC0OiJ1689eRsJd9A1MV3jd2URplUyG2h0gT1Zff9RMp6lBR5391rpzWJvEE
	hu02PhZD9sDdtmN9bfPT3l2AiPp2EbvZU41KsToRMq1duTiBPqQu3d2mlbkLnVKHVpGKmBofPdE
	9my7KeDjaUzp8uinV4BC7AgxxUpNeHUMWmmcxet5vZkT0vFs/ht7+nO57S4lmRYFtV8B/esOmoc
	TsH6FkAQGrkX7TSduPCKZo3N8FYyE/4iE1ByYLAQD0y6zdprrXaG3DlhC7NyHQnf9zAu2MQ5Ry2
	UdtghFVaIBH6vSbcYosHkzsgEloOKZZcjtUP5O9NElSl00Msv03uasjsK6dk3XN2AQAKOaWAp50
	g8xhxmd2jWPapQ2NiPpYuHaPa9n+xpQL6P7rFmllyS7E+VS/zhxHcv3S4ESLdTACPcLGQt4CYud
	Ggry9tQLRH1nSU2rgwn1o5Uy0jSiefJQOpRSNZGMtm+VzQCyP8/i69rurguWYxVSINDBH4IDFw=
	=
X-Received: by 2002:a05:6512:a8a:b0:5c1:ac5a:52e6 with SMTP id 2adb3069b0e04-5c505531fbdmr216511e87.24.1796961519571;
        Thu, 10 Dec 2026 19:58:39 -0800 (PST)
Received: from dau-home-pc.. ([212.35.185.226])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a67e8esm259652e87.84.2026.12.10.19.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:58:39 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/5] ip6_gre: use the inner protocol for ip6erspan xmit and the MTU floor
Date: Fri, 11 Dec 2026 06:58:36 +0300
Message-ID: <20261211035837.666965-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179688482676.3148.4895249083648492773@kernel.org>
References: <20261208033824.215908-5-littlesmilingcloud@gmail.com> <179688482676.3148.4895249083648492773@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

Hi,

> Can the mtu reported back to ip6erspan_tunnel_xmit() be larger than
> what the length check right after this actually accepts?

Yes. I confirmed the mismatch in a VM on net-next d61ae230f2f0 and
on the same base with the full v9 series. With native ip6erspan v1,
underlay MTU 1400 and encaplimit none, both kernels had the following
delivery boundaries for inner IPv4 with DF set and inner IPv6.
The sizes below include the full inner IP header.

                         Largest delivered     First dropped
                         Base       v9         Base       v9
  Untagged               1330       1330        1331       1331
  One 802.1Q tag         1326       1326        1327       1327

The base already advertised 1338 for untagged IPv4 and for IPv6
with and without a tag. Retrying at 1338 produced another ICMP
error advertising the same value. Those cases behaved the same
with v9.

For tagged IPv4, the base sent no ICMPv4 Frag Needed. With v9, the
sender received Frag Needed advertising 1338, and retrying at that
size produced another Frag Needed with the same MTU. So the series
does expose the existing accounting error through the newly selected
IPv4 ICMP path. The measured delivery boundaries stayed the same.

The series establishes consistent inner-header validation and
protocol classification, then uses that classification for the
transmit decisions. The PMTU accounting needs its own correction
for the ERSPAN header and VLAN bytes.

I'll address that calculation in a separate follow-up patch. It
will make the PMTU update, the size check and the value returned
to the sender agree on the available inner IP size. Validation
will include retrying at exactly the advertised MTU and checking
that the packet is delivered.

Thanks,
Anton
