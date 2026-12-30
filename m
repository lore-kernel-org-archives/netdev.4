Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673276;
	b=uky5UIE27breyiQXyAfglfY+gxx/DDp27QeF8U63L+Sqg98lIA6eKUvWHVYTc4ZofhUE
	 aT8T0T83Liq5UBd7x581wM+xXeoIpvjZ0BjLg8Bm35lsii70haaDz1/wjQKzHfO13Yuei
	 b5hFsz+q5kBG3Tqtggq0kyK9fqeFnvucMB6YDu8fXS94KabuIseMPA4IowULL1Su7TurC
	 qOPUdhO2WXx426eTWAwqRr8sabNA5rvwEtXYVtBnCLpvCU3PMOd1FapNKR4Kozl8b0OTu
	 aIUCHQdRXAYNRcs9rFowZX0icbOy8B4GJ8YA39gHX/LbbrroIu2apDsKjDAXrELnrQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
	b=xV2FycNl8BYi3D0oei6TKD9UKjbwOLZnAwwE9Hicuq4SEP2kV9ElCqZD2vxFcZMAhxQW
	 42S75mD72cNjHoHm/sgTOwh2zJaXWSWOTQOsFH8K6VBf+mAANLwDMHz3i9g1RXYZsBUbD
	 MaOGtE13oAMpFMjHIP0j3LZNow2v1gdB+mPBPjDtLa73eqFRCvPM4i6nvpD9KuHFlaYB2
	 RIPmMbIVAB9Q28WpJWsmSK9ByXmjL7QkCJI9W9dqcnn7/WidvWfEmciTMspbXX73fjl74
	 YNXePGQlW0IqnVTIciBIsDBdaKOkxDuOfYFoKOz2lWKLkVUWZAvCvb5/Uxm/SHvt9JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ7odgA3;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE41C606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE41C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ7odgA3
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f743644693so43077545ad.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798673275; x=1799278075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
        b=dQ7odgA3ayAQTpZ9+8sjITaVkEoqS2lqE+rOGFpaGeVqPA5LwIHDjCXx63OfqI/Qqa
         bAEIKQuE/PL86ozc16EPIHWmG76LvLINzNqST5XvTvDI49lZiVi4iRYSew2L3OAaQqA/
         hktSN+/kTr40cPqpDy+Cz6Ah3CjdrogQ30z0ltt4FHFOHCBUJETPGYrs8+jXNZjfw6M1
         ThljZCGY4WuJkX9j3XII0EJu6VClUM2xxvgohmWkhiv1zn1gyOvY8FE5DrIktgJOmR3f
         TAGMh3rPfeXGJPrkFuhbRGglE2qVvKqSs7BuVbPmzio5XZPxGzMzvxv4Jzq1GSJx/0U9
         PZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673275; x=1799278075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
        b=Sm62qqL6aWFvxjDCSOZLdUHM0X441q8NbRcJLso3erMJmnv7XF8R/nVsBRa0CStIBm
         2vKTnG/n00S6FnD5xVz6HFMxowhFL20Y/B/4m/Xg+iiVlFZqSb5qqzxkkc70g+CfcUL0
         Uop4kTdVIdeQNm3ne/nDmeejoYvw+aygCOAq6Z436GqzlAUIDKoWuPSMc1bSPEzxv+kc
         qOIW2i9tOOKrFOScMionfMe4HQZaNyXtb40XTNuPKltToyQRAkSVZNAn3Tr4bVPkPYDk
         S7CoCwwpccZRvEyZ4kXg/2cZXFKVkMXYmgTEuthJJnXUAfD70C8NQbWT4kJ1Omx98lhs
         7ryA==
X-Forwarded-Encrypted: i=1; AL+hErEbI8Jqqc+wXbYv6DqK+F0MOGE+ACCkdH2zLc2lUqYsxrR8m5zjtizDE2V28O0hD3qKE91HTlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYYaHJW4kdhCyIjXjhbnsThk5MqALDRu3R/d/pT89Mw9ifF+jE
	cxJNoAQBwAaA+UFJjiGovtgypxmHYVNIzxEuABDPGo2Fta/1fbQggzaw
X-Gm-Gg: AZFdTZfrC8gXBKN1nga27j+VOjEOdysjGwdkM22DDsnxBgDG1eSg1rNJzs8QJcg6l+x
	OLmjcPiUWKcRjy4Wn2j0IutJ5MobdFTjBtXTEjEsOmHHwmHWZs9Mh8szkWMmog8YbYE0vRzPexo
	jVh8MtIPeiklBA8tH2GiZmEKg5qHiw0w0/FEmSe6ZLDnL5O+SXTJnnf14cQ0nxSCeRhiLZaw3UA
	UJVHrpN2zrJWdTcvlEujsyulJ4tfrREOfV5DMhAV6T+a7VGZRLVZ1fl8LO70GJEaDbOOCysfFf+
	eznElfGNab9HNSmSL8ufm5AeAYmksPGoRT4C0DV5dSJ86vQN0Bmir5Q3lwJsOX0uhW3782sc0Pq
	V+tSnAEJp2/kWcNWazKHelZ38ZIDx4szzsGD/3sS9CXf5dXdSfXU91kzfbNbtexXRJWTX5p5CdU
	w3lz5MJ9G33uULp4q0oPmCymTrFy8dbyCX16gDjIvnSaBLafgoKQOAK4X81OIazOF4K83+2oYO2
	9kJVUpnNV1nJs5k51Kv6aaf6yIee+cSv+p/zVWY0t1PLiDeYHvfjYXyMVoQINsUpB++wBygPjrX
	eR6P0yiMSxjHSF1YuYnXhzVgJSC16vYxeO7vtjic2+8QIpnW59yLvpI+9bEDL5g4
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr214792585ad.34.1798673275030;
        Wed, 30 Dec 2026 15:27:55 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm231649245ad.49.2026.12.30.15.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:27:54 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Thu, 31 Dec 2026 08:27:46 +0900
Message-ID: <20261230232746.1618-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <b768de97-473c-4e5b-9ab1-324bc57971d0@lunn.ch>
References: <b768de97-473c-4e5b-9ab1-324bc57971d0@lunn.ch>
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

On Tue, Dec 29, 2026 at 11:42:21PM +0100, Andrew Lunn wrote:
> So if we do need to add a hot path check it should be in ntf fwd.

I agree, the bridge should not pay for this. But mirred gives the same
packets to the bridge and to bonding, so nft fwd alone is not enough.
Jamal, would it be OK for you if mirred gets the check too?

I would start with only this:

- nft fwd, nft dup and mirred drop a packet that has no Ethernet header,
  if the target needs one. bpf_redirect() already does this.
- When mirred gives such a packet to the ingress side, it adds an empty
  Ethernet header instead. A drop would break [1] and [2], which
  redirect from a tun device to the ingress of eth0 and of lo.

Only packets that are redirected or mirrored pay for it. I tried it, as
a test only, it is about 60 lines. With it, redirects from a tunnel
don't crash the bridge, bonding or macsec any more, also not through ifb
or a shared block. [1], [2], PPPoE to ifb and an MPLS L2VPN still work.
What stops working is mirred from a tunnel to the egress of an Ethernet
device without vlan push_eth. I haven't measured the speed.

It is not a complete fix. An unprivileged user can still crash the
kernel with a filter on the bridge port or the bond itself that only
removes the header, like vlan pop_eth. That could be refused when the
filter is added, so with a one time check. A few setups are left too
where the device type doesn't match the packets. I would look at these
separately, and leave alone what needs real root or only reads.

Is this first step worth a patch, or does it cover too little for you?

> Does the qdisk look inside the frame? How does it know if there is a
> header?

fq_codel and cake look for flows, but they start at the network header,
which is set before the packet gets to ifb. So they don't need to know.

> When does the OE bit happen?

Below ppp0, so packets on ppp0 never have the Ethernet header.

I won't send a patch before there is agreement on this.

[1] https://github.com/nanmuyao-tools/ghostwire (README.md)
[2] https://github.com/1orz/tailmask
    (patches/0011-router-android-vpn-ingress.patch)

Thanks,
Minjun
