Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849872;
	b=B6mNpGOYMROm5ZGGzG8+0p9CTsTTrd1UEZYb/KTth1HIJ6wwj6rPmNsPzSIWs5KuM+GS
	 SuQDqiOd5mWaGMflNGG6pAvZEQXl/q50kNn0K9YoU4ovn2tqI+ASC7q/LrojhxSgPDb/b
	 gCTnSJVAmMOmnndVWessW2TrBIN2or2eo7zC82cVHktIB0wp9GVSu+QRFMQliyEVNIZ54
	 shDCEzDJAegn5DS9WnubytJcQZTyvrQNRcOVFsZkp/xVS3r5jIIYNhmWizkJBRdLUdh56
	 LYnF9QJLfkoz6V8WG9WfAMcKpMPPcgY3NCs3dhQKC4Y0l1jKJQF1FlGiP8p7859oZuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=45LFLba7xxLzS3+W81txOSQPwJYGocGTx1BM94S1gcQ=;
	b=aQb72I6fG8xh9SLNW1TS71L1uQZs7eHl57sTKVMl2Uq28oJVXNjIWctTWbUyqjiOQPh4
	 i7Ub2AOgOAgkQO01SJh/0pE+Wg/jW/0P/Jw6YFg5AT1odyr9K66MKP39L+gerSsxxJXBV
	 GSonSJmtB6OxO4aPhtqc0d8YH+yZXsl5cXaEOAVBF0hPMDHB0lVkfg27UeO0RuJaWoh+t
	 XcteGCAN7G20wMBog8U39pO1cuDOrqO/pWAYElQ+0Rwn7Lg7k6kGMfjCJPbwYOYqprtbm
	 72aqfzTwLoI9eKRO4stIAGebvvv4bC1/xCn8PWB6wL2zcxtumMBamwnl7ai1XhX1HJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0tJAgJ2;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA17B606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA17B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0tJAgJ2
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386b3524415so459135eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 02:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797849871; x=1798454671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=45LFLba7xxLzS3+W81txOSQPwJYGocGTx1BM94S1gcQ=;
        b=i0tJAgJ2zv0XQnOLJTUQDflkovFLmVOOVPjn9zTAAa3G5qLhw3p9YFscHYsRJJGXCa
         MLPsK24wipdrxbFbFLksNOz15LORNB/QTc6IrXt1F7jHJwAN9VeeN8o4uShJov2P14Ck
         q0v9xt8cltFM7ygjKXxPFWQc2JtyrblAK9NskB/k0dELdH+bRTWAUnAiyHd6DHgvdU5p
         gazHgZptgC0ZE/ZCutsjri/e5sfFVpVJDiDiXq/vnZSYgTas9MVwJ08O6X99OonVEPkb
         LN+KNzWlZA40Py0jlIwo0gS2J+T/cbMapi9scyD4erRMxHHo532TPLP98ttN/0yZ4MGP
         jHnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849871; x=1798454671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45LFLba7xxLzS3+W81txOSQPwJYGocGTx1BM94S1gcQ=;
        b=AxOrogKhW8qx3kwJj04Mfnqxuu0f/hEJ0Do65QzTZ45FCTSM6JbWvYph5orvuTGlIE
         EQ9jZibUmbLBVnAjLEsdWHm+xOzt6XO3ryVlgPuZe2QbJ/m7IzoV0/GBwQqU6Hn/PrtO
         pNVqXK12Sb5jmXtbUjmkVCu2Xskl+9PWNGPSrDmcB8cJIUfOk9vnj4w8YmM9vUCcnUGK
         kpp7On1c65hJb/OVAmFJ45uh8TUO6R4agSzeLtORVD6ej6VJtfjR+C2f+cLWypZOOCBU
         zoebvMnA5D9skM95XYLVxTgxDetyXP5q7JHHv6okhfUSV4GLno3fLVua0Z0bl+9lfSYE
         D2/g==
X-Forwarded-Encrypted: i=1; AL+hErGXMJnG1e8KPJKkXeJeWw/ucSFYaYJBLHBSGY3YkBY5yRjjm/Lc/RcIUfDP0l9AQJu0tG7o3iU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdlgcYQZ4V+LD6MqayJLg3IXmn9TaqTBnXXMI4PSE8TOIb3qps
	k68aLA5HOgyejXZctx662N9skKFFDjmMwcYACZSGuD48EK/9if45/igX
X-Gm-Gg: AZFdTZf0VLdrvlWJQhf+zESMDsNl9uSOSoruJ7dfpR+nxDf3T8pxxWODkRmkRUMLXMv
	a5MomfpSDMMOxviPvGnWikWR6CYEb8pO7SZCtthugJtGaL+M/EylsHEatXsLAUW16bsZxyCmSgk
	7DsMCuqiz+tEFA8YcCu/DJaSE0udFitzPgaPpzclyngvIyQOZk+oPEm+xd+503kM7ypozoYc+b0
	+eHaxt9Vn5KAfmlfNHRvoiZSq71VHEx5AiV34Cozr6pHZxTzyT7RmlGyURCoLXCQk+pszU14SrS
	WYbSzhV1s9J8UQRF/HZx5q5386i9Jd0+kxp439cIHBeulF1/08m7W4xbHyDE5lRd0LDvXRH4ikm
	gQjR1jg9u+6cmixmIBjU3iTv3cyLDz1Qwn3R/1uk1TAtwn6PQAMEJm4vMeNyrslY3gkBnb8898R
	1VX2mdky4JDWORdhUG0gn68q5Pz2MLVGbkso4lPBflDQC09Bk5zG/Q3tOu2Hfeul6qaDrH3ZxUP
	0gkS02UH2wgqIPlKtvQ3kHJ/yboIKSE3AeOldwJ/IJQvsGRnJ+jv7G7lxjWNjOUxqLrRulhhmJy
	qg2AxA16euqitUZw/0+JStXUuCZ50t2s/avLbXsHm6hz4BKle1MzNrtn/98gRJr80NSgnT3htZ6
	k8Zin8ntBjBKndzVTVUYgFqWFeVrPwYhoTylU5N1yiXBOveO0aOayC1lTeA==
X-Received: by 2002:a05:693c:a8e2:20b0:384:cea9:a109 with SMTP id 5a478bee46e88-38a99c89fa0mr8818090eec.0.1797849869915;
        Mon, 21 Dec 2026 02:44:29 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm23689192eec.14.2026.12.21.02.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:44:29 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Ilya Maximets <i.maximets@ovn.org>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@nvidia.com>,
	Yossi Kuperman <yossiku@nvidia.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: Re: [PATCH net v2 3/3] net: openvswitch: conntrack: fix skb geometry after defragmentation
Date: Mon, 21 Dec 2026 19:44:12 +0900
Message-ID: <20261221104412.168170-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <9e4e7faf-e11b-476b-901f-5618c07eb273@ovn.org>
References: <20261218102225.148646-1-z2ad0nam@gmail.com> <20261218102225.148646-4-z2ad0nam@gmail.com> <80ec6460-95e4-4d7d-8e85-c955089383c5@ovn.org> <9e4e7faf-e11b-476b-901f-5618c07eb273@ovn.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/18/26 9:24 PM, Ilya Maximets wrote:
> Or is it not set after morphing a fragment that didn't go through
> openvswitch module?  If that's a possibility then we may need to
> drop the packet in this case as well, as other actions may expect
> the valid offset there.  Please, check.

Yes, that is the case. The reassembled skb takes the first fragment's
mac_header, and nf_defrag_ipv6 in PRE_ROUTING can queue a first
fragment that has none: the SRv6 End.DT6 behaviour in VRF mode calls
skb_unset_mac_header() before handing the inner packet to the VRF
(end_dt_vrf_rcv() -> vrf_ip6_rcv()), which runs PRE_ROUTING on it. For
a global destination the IPv6 fragment key does not include the input
interface, so a last fragment going through ct() in the same zone
completes that datagram.

I reproduced it in a VM, with an nft conntrack rule in the netns. On
net without the series, the packet leaves the OVS output port with the
end of the outer IPv6 header in place of the Ethernet header. With v2
it is dropped because the key says Ethernet. With only the
skb_mac_header_was_set() check removed, the offset comes out negative
and the push-back ends in skb_under_panic().

In v3 I'll drop the packet whenever the reassembled skb has no MAC
header, whatever the key says, and only then compare the offset with
the key.

Thanks,
Sanghyun
