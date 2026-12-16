Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385357;
	b=E1qMT/QgaWKfOC7kMViMoaqsAyALYT+Rz6WzkA4bS8NqUt/XR6ZyTaIJke3P6yERneHz
	 ezmfcin51zkl5mb3wvR17rdeYm3K4SE7xVFqjJRtYCBE+s9W18O+2MgQ1CrmL8zwZmrSK
	 ngIGwZp0iePigbbbWe7+1EuFGCfEQ/qPPf+kZN9w5h5m8lXMVhlloWIu43+yp0tqmeHDH
	 6+YZdP59mw2cxrr/hq3x5zN44Z0x3YjxW1fcujJHL00jzfKH+wWF07UVyfS1gufT2p5zN
	 buC1OYyDiOMN/1VcKf4HL9WpwDw4TCVbz8BoPbelts4D4d/lVlbz4ryk6oRB4y8DZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zVH3IecPjuLV+3npsf37oeynh/+xTyAgRIErlQcdMrc=;
	b=fQNwvfFL9Xg/5A6bx4v1UnYL20t/SBXlU0Dw9Hz5AU7XJJi5ZG7sPJIqxOfKJtUn5oPs
	 Upp/0ZbNXSDJ/JDlTGj2e24s1hMnXo0r/jySd+PfaSWMcERxe3wtwjP1e2al8XDOf3Hjx
	 sJ+XCf0TtRCnPY2gOQYTUJOj2Ce6YJopSiB8hYX6y7utgVFaufn4W22hL5eYKOaFy6/q8
	 zwf85V0Zka7IbEqxFwSLBOaopN5GiygMrncn6jh37Vw9COQxdpE6/AHCAcbUECn8B8vvQ
	 jJ7aYDw8oF2Li+caqnLqW8XEAChcxhzkXuT65wdQbRuXZJwSPPtFGYAtj9ocqTpVlEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abF8Zskw;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D55606A690
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D55606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abF8Zskw
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387609bc451so1694601eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385356; x=1797990156; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVH3IecPjuLV+3npsf37oeynh/+xTyAgRIErlQcdMrc=;
        b=abF8ZskwKlLOsf3ROfULO/80Dq9piT0HEKgyADyNoWaD3xNv58wa+Ez04GElkleWdZ
         a7oD25uAGta9nS5S4hOXPDJy67vvTFYIhrBZs31y5WxLMKWOktIyiz7yObLBUxr7eSHK
         czuJR+SurI0G+YPDr5F7NkYkEmx14yck15BFfbiEdJEJ2bF/ieJH6ukfLLnya3+NQ+z+
         dvr90DlwNZhKXekMV4KhOBjamLMZ4m/WsFgpYDM2hU+GOQ4ovdiHCt7IQmNavgL7XYtc
         2bc3kJn33zN7qY5rZyC2EkbNh2Wau4ylTYhRNwnWM4+I/s1j1a1VwPSvqXWENBu6kWbq
         4tVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385356; x=1797990156;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVH3IecPjuLV+3npsf37oeynh/+xTyAgRIErlQcdMrc=;
        b=EvuVu4hu+3gIPwjXOgPNZ5/8BpXQ+S9QZ0xMb6T39fUY96/8cKJda5XT4R4fii+rS/
         NCsucX4k3xaXhozk4ZVHWV2NgzWQXc32PfS3itxVSCO+h3D5j+zLBquLaqptpxYlVKUe
         FJG7EEZ4UbZQ6BVJ0TtyQZjDKB6x6ulwyeObRc6k92xPc85ZkI6X53ZNoML9XcsCB925
         aVhgCz9WwpW6DacyRbuqni8H6UKvSspMfR5EDFNTu/qv10fLepoJfFeo6YaduuEPCsAL
         p2X0GcnsKiCfIXRXeffRORmDHMNyC3llBiHO2K85MD2o4+Q33qluvci3xY4TwZkWi70X
         yWtA==
X-Forwarded-Encrypted: i=1; AL+hErGQBb+zsL389iUhexORommfinbqEjeh1LyntMswcWWrIvUx3zhoU5YLwUe+8DPZT+VFHjlabfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXd9U3e3jPxcy5JvPavysFiZuIvPzItJ7LqdXUS5bXagZg1uav
	aPNEQDxEhhf9UD+42FUjTvo2H/EkohmTC69AR69NqMKRns4YUpZVQLXv
X-Gm-Gg: AZFdTZeF83uU1iZSrfkvDVXkWYf1/52pJwyPJ1WMT2/hhXvSWXk7989VfkGbdyRpHkT
	uyRolpWrCpM+by2knag9ktoapW4DvGosrMo0sg/3ne/++FjVIUVWKic3YX7e77z451CB3NaFpag
	RggJFrpjKGm91pJRZAORPVLzy26Pe5BbYpAX6yGn1VR+5fz/fq3kXklMXJEFPMimLOXofoU22ec
	Y9+gEVImjYC4OqerdoP3KX5S3TgFcm8w4Stna17PeGCSHhGpKIXh6FdZrwf/uPO6+r4HeeojZX6
	H1n99Z/AfwL1DoGPqrxUgPPFtwLjeieP3wNfodKa4cq0dMA9ox539cJDU1ziYRj6Y3b8j5mXo+s
	hnvjBoJlKkQPBrfIiQ1ZQIpjUZ70LapVulO5JRk9a5Mcfh7aD2XE0j5LoVJJt1lpB266GiAZzlQ
	IJOOb7fzmtG8aL9CbOcqS159uXs0rpfbVofPdBiZbXDY1JnGa0MJ/TwaWaZK9rP/9aIAQoFLOSo
	+rf0H34WCCtNHh5wV1w8FHSB7LwoqsGLQW9yPG9T1SqApU9Nil6BhkCypOjCNqg/T2xUgYI
X-Received: by 2002:a05:7301:2926:b0:387:632e:ab64 with SMTP id 5a478bee46e88-38a57b33065mr664023eec.13.1797385355960;
        Tue, 15 Dec 2026 17:42:35 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm8092231eec.3.2026.12.15.17.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:42:35 -0800 (PST)
Date: Tue, 15 Dec 2026 17:42:35 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>,
 Jiri Benc <jbenc@redhat.com>, Edward Cree <ecree@solarflare.com>,
 Edward Cree <ecree.xilinx@gmail.com>, Jesse Gross <jesse@kernel.org>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 David Lebrun <david.lebrun@uclouvain.be>,
 Alexander Aring <alex.aring@gmail.com>, Nick Hudson <nhudson@akamai.com>,
 Max Tottenham <mtottenh@akamai.com>, Anna Glasgall <aglasgal@akamai.com>,
 Mathieu Xhonneux <m.xhonneux@gmail.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v3 1/5] skbuff: add skb_clear_encap()
In-Reply-To: <ayCalWkagOazLLe9@fedora>
References: <cover.1797260836.git.kyuwoncho18@gmail.com> =?utf-8?q?=3Cff5d1c?=
 =?utf-8?q?5c2cde5e1296dbdf2afeb02c4bc127b284=2E1797260836=2Egit=2Ekyuwoncho?=
 =?utf-8?q?18=40gmail=2Ecom=3E?= <ayCalWkagOazLLe9@fedora>
Message-ID: <179733516190.107746.2120870598509392856@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Hangbin,

On Tue, Dec 15, 2026 at 09:40:37AM +0800, Hangbin Liu wrote:
> > +static inline void skb_clear_encap(struct sk_buff *skb)
> > +{
> > +	skb->encapsulation = 0;
> > +	skb->encap_hdr_csum = 0;
> > +	skb->inner_protocol = 0;
> > +	skb->inner_protocol_type = ENCAP_TYPE_ETHER;
>
> The name is skb_clear_encap, but we also set the inner_protocol_type to
> ENCAP_TYPE_ETHER blindly. Is there any possibility that the
> inner_protocol_type is ENCAP_TYPE_IPPROTO?

Yes, it can be ENCAP_TYPE_IPPROTO on entry. ipip, sit and ip6_tunnel
(FOU/GUE included) set it with skb_set_inner_ipproto() on transmit, as
do ipvs tunnel mode and the flowtable tunnel path. Such a packet can
cross a veth into another netns and be decapsulated there;
skb_scrub_packet() leaves these fields alone, so iptunnel_pull_offloads(),
the SRH decap or bpf_skb_adjust_room() sees ENCAP_TYPE_IPPROTO. Today
those paths clear only skb->encapsulation and leave the type and
inner_ipproto behind.

Resetting the type is intended. ENCAP_TYPE_ETHER is 0, so after the
helper both the type and the union are zero: the state of a freshly
allocated skb (skbuff_clear()), and what skb_set_inner_protocol(skb, 0)
would give. ENCAP_TYPE_IPPROTO next to a zeroed union would describe an
inner_ipproto that is no longer there.

Nothing after the decap relies on the old type. Every path that marks
the skb encapsulated again writes the type with the value:
skb_set_inner_protocol()/skb_set_inner_ipproto() on transmit,
inet_gro_complete()/ipv6_gro_complete() in GRO, and in this series the
Geneve GRO hint path (patch 2/5), whose hint geneve only builds for
ENCAP_TYPE_ETHER. skb_mpls_push() checks only the union, which is now
zero, and then calls skb_set_inner_protocol(). The readers of the type
(skb_udp_tunnel_segment(), xfrm_get_inner_ipproto(), the drivers'
features_check) look at it only with skb->encapsulation set or with
SKB_GSO_UDP_TUNNEL, which the decap paths strip.

So I would keep the helper as is. If it helps, I can say in the commit
message that the type goes back to its zero value.

Kyuwon
