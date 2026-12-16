Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410458;
	b=hIBTC1YIXxaM2xLqRe4G4hvkuviuykbzGZT9yzkmMwmTOtnRrsdGpNnbTG5EouJQAakK
	 BGqWVMepFpUGftbcdIvZhMPUcHMa+PcsLt5dIqDj3RyuiIK8jPzlsbnSd/H0b7LLGiXq0
	 bdq/Gd9jJgn2VZQddWDrZ1AsQ7EthWDoQ39KtN+/Bb4zpJg4/pccQjr1Ew1J7mWQVvb93
	 hu/Qmd4q6gC0jAb4nMCOEXuhyeZ3yXrm56AXJU2TbESvQXCVsoruB2wFNI6p9s0LBzoOX
	 BplsKO4iIfGb9txbHb/GHMGsfXF9bzMSKsz9Nh7bFTosrEqhARqjYCe0xRF33cZhjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s/A2W205h97cnhYU6S68Hj0Pueu3nnEWt+jCXVFiwCY=;
	b=z/J2VfcRpx5p/zVwu1f0yZImfaWZzP3mV4sFE/byep5COqbvPByvFSki4TQA1HnFGlkh
	 2c1TW31T7EPM5OcvpHIQNxqHrkfmAICZc+s5ZOwPD4FQKqi6FKyaFWLF5K0BWXoBgH3Fe
	 IZ/WnLgzQnuyxkLASKnDifsANXBbW20tfD+oONv6OTnUroaT18lmKooUJR5F/e8obcJtp
	 1lvuqCA38xYZZIqn7vGsmn7ZB/EoLU/v1/PV7o416u/uJ0yT4NjpOxmBhQgwhjFih9A8N
	 yqz+BdawFfSNaosV0lqwPaVCAM2LYG0vuPTOcHprTExY2bw/r8TupiTiSed3keNn6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDp2AUC8;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263D8606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDp2AUC8
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso2087753eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410457; x=1798015257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s/A2W205h97cnhYU6S68Hj0Pueu3nnEWt+jCXVFiwCY=;
        b=sDp2AUC8TpIbsG8ER6U3PVeo8C5HnhzmbmlPRtQt+ysFm5Id34Nbd0e37zPSd/Wc/Y
         3tvs/gDO8i07nyymV6naR7YgAWOc6XFtOteMH0GbSEv8vtiSTTSr+NfYfWXM+EB04K/K
         GPZXRX6YQhDz0h+sgz7LT2fYY39s10ZGxUVAbsIiWpfRBFb5e0i3DbnxCJrQcO5P1puU
         9axoU9EEXpgQBWLqCijqvD3ELBq1UXppWFT2xb3MWXeY/wNjuOXkOlIvZi2oQ6j+hI1W
         ngeS2lCnvMs6GrDWh6Bw5HdvTolMylntX1NcJN5rZA0RHB0mQkQolcdHzE8UGjbGnKc+
         FPBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410457; x=1798015257;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/A2W205h97cnhYU6S68Hj0Pueu3nnEWt+jCXVFiwCY=;
        b=mlxVTLuefUudMNqp3DwNacJinGF+TwaGPOOg4FIR71nvkCYEbvCwYsaPCIgbO2aNeT
         vj8F7ULBPAnxe424Eg0nBgWBv8YTR2pjzSlEwG7I9qljGq/DSC2pExEoNel6KbPupdlM
         KoVFp1badarSNr1DCHP4raqs47YuCC/atX/bIVHF5P5PDW0Z1PqFpPW+iosAKUknSEiH
         lKY+OO+WbURNwN1G0j8yR72jV4vVnLuprgR+sVGdNLWz5ouf2HpbGuCdnu1xfOqdRBA0
         eLXrr05RNLTp6b0ttyF1JUVWvHu0q1y6yH2N78fvZQIKyQdVnBuRUTg6MXlHNfOBiSbx
         Kanw==
X-Forwarded-Encrypted: i=1; AL+hErGXGuGyLXDSzuspQMLXJyIO2noS40xtMOfDuBLJ1ac+oBGH453i9dFvFTJ2plpowBTec4cMXMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE22jdnq1VBpEhCBLKNE/IohST8hOTGOjBAC3Rfx1XlUa42szUM
	WaZRf5BUMTre4gdKEctZhtx6blcqej1gt8uzyyO33hsrvhtM6LrYONxJ
X-Gm-Gg: AZFdTZcZCjYMNnHiVjo1VGGkb2Wj5IM341eYfihL1vS8zqspulW50Yfn/+9tITDjH+A
	8eXFA8YdR5SYwV7nTyd3+mf7I4es2/KIrJ2jZ1JfKnHIflYQIw1j0MuWxCyxp07jCm6sCFuK6dm
	ys97EsU4jS2Szq6u5B7QcPuWI9H8a81R7WCHmB5p7KMc5aG6JQIkDJiN6CE6whV+KY3FREywVcO
	d1xNwl3SwiL+M8VFIQsGto6MIyGG6Fq6/WBs8wwJhqET/B1eOgZN/40MZtalUUUlLtx6p/KYTra
	kiMjCl+OB9XCXB9PPQynoQuZNRyiTFIlsDmbcxRRfAagN6cyBu4cY1toPrz0gbaiLFUgW/7PoOx
	1xZTexJPV8zBTgLUmf8bxHdsCuy8lLEgwwb28qcNCY/EG9nyE38GbImdDMsHUMfj0hFXF6DqMxG
	xqwH2t/7LtlAA3nLn30Jg/uG6CLly13bE+lyFpB37FMVhkSwMIZzpPdO+RrEjvl+ViAlB82IANI
	RoybHLMd9oK0S1IN9Df2FrSO+/BcOZ64wHm1Va9ZRU3qRbQ2crOVQH558Ja9ApJyZguRz7CzgLD
	BovIqUSs/Op7acvezngqedqw+4Oxh95ZygsU0ESW9NhFhf9Jle8=
X-Received: by 2002:a05:7301:2926:b0:387:632e:ab64 with SMTP id 5a478bee46e88-38a57b33065mr1937602eec.13.1797410457124;
        Wed, 16 Dec 2026 00:40:57 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm10435839eec.11.2026.12.16.00.40.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:40:56 -0800 (PST)
Message-ID: <8087e44f-4f6d-4d74-bde6-bce572921cd2@gmail.com>
Date: Wed, 16 Dec 2026 17:40:51 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] vxlan: fix NULL deref when joining a group without a
 socket
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Edward Cree <ecree.xilinx@gmail.com>,
 Antonio Quartulli <antonio@openvpn.net>, Jiri Benc <jbenc@redhat.com>
References: <b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com>
 <b3682f3b-f895-4843-815f-7f8a09530ba3@suse.de>
From: Wentao Luo <luowentao077@gmail.com>
In-Reply-To: <b3682f3b-f895-4843-815f-7f8a09530ba3@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/9/30 at 0:27 Fernando Fernandez Mancera wrote:
> On 9/29/26 2:22 PM, Wentao Luo wrote:
>> vxlan_sock_add() ignores -EAFNOSUPPORT when creating the IPv6 socket
>> of a metadata device, so the device can come up with vn6_sock NULL
>> after ipv6.disable=1. A later IPv6 multicast join still uses that
>> socket. vxlan_igmp_join() dereferences it and oopses.
>>
>> This was observed on an external vnifilter device by adding an IPv6
>> group while the device was up:
>>
>>    BUG: KASAN: null-ptr-deref in vxlan_igmp_join+0xb8/0x18c
>>    Read of size 8 at addr 0000000000000010 by task bridge/729
>>    Call trace:
>>     show_stack+0x18/0x24 (C)
>>     dump_stack_lvl+0x78/0x90
>>     print_report+0x468/0x5cc
>>     kasan_report+0xa4/0xf0
>>     __asan_load8+0x7c/0xd0
>>     vxlan_igmp_join+0xb8/0x18c
>>     vxlan_vni_update_group+0x2b4/0x390
>>     vxlan_process_vni_filter+0xfe0/0x1750
>>     vxlan_vnifilter_process+0x218/0x270
>>     rtnetlink_rcv_msg+0x1ec/0x514
>>     netlink_rcv_skb+0xc0/0x1f0
>>     rtnetlink_rcv+0x18/0x24
>>     netlink_unicast+0x4b8/0x558
>>     netlink_sendmsg+0x2b8/0x584
>>     ...
>>
>> Return -EAFNOSUPPORT from vxlan_igmp_join() and vxlan_igmp_leave()
>> when the address family has no socket. The same leave path runs while
>> rolling back a failed join.
>>
>> Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module 
>> parameter")
>> Signed-off-by: Wentao Luo <luowentao077@gmail.com>
> 
> Reviewed-by: Fernando Fernandez Mancera <fmancera@suse.de>
> 
> Just a nit: the checks on the leave path are not necessary. While I 
> think it is fine to leave them just for the symmetry, I do not think we 
> can reach such path without succeeding during the join and if the join 
> succeeds it means ipv6 is not disabled.
> 

Thanks for the review.

vxlan_igmp_leave() is still reachable with vn6_sock == NULL after a
failed join: vxlan_multicast_join_vnigrp() leaves the failed entry on
rollback when vgood == NULL, and vxlan_vni_update_group() writes
vninode->remote_ip before joining so a later down/del/update calls it.

I will keep the checks and clarify this in v2.

>> ---
>> Simplest reproducer. Build with CONFIG_IPV6=y and boot with
>> ipv6.disable=1:
>>
>>    ip link add vxlan0 type vxlan external group ff05::1 dev lo dstport 
>> 4789
>>    ip link set vxlan0 up
>>
>> The NULL pointer dereference is then reproduced.
>>
>>   drivers/net/vxlan/vxlan_multicast.c | 12 ++++++++++++
>>   1 file changed, 12 insertions(+)
>>
>> diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/ 
>> vxlan_multicast.c
>> index 3b75b48dc726d..33ec1fd59ca82 100644
>> --- a/drivers/net/vxlan/vxlan_multicast.c
>> +++ b/drivers/net/vxlan/vxlan_multicast.c
>> @@ -29,6 +29,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, union 
>> vxlan_addr *rip,
>>               .imr_ifindex        = ifindex,
>>           };
>>
>> +        if (!sock4)
>> +            return -EAFNOSUPPORT;
>> +
>>           sk = sock4->sk;
>>           lock_sock(sk);
>>           ret = ip_mc_join_group(sk, &mreq);
>> @@ -37,6 +40,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, union 
>> vxlan_addr *rip,
>>       } else {
>>           struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
>>
>> +        if (!sock6)
>> +            return -EAFNOSUPPORT;
>> +
>>           sk = sock6->sk;
>>           lock_sock(sk);
>>           ret = ipv6_sock_mc_join(sk, ifindex, &ip->sin6.sin6_addr);
>> @@ -62,6 +68,9 @@ int vxlan_igmp_leave(struct vxlan_dev *vxlan, union 
>> vxlan_addr *rip,
>>               .imr_ifindex        = ifindex,
>>           };
>>
>> +        if (!sock4)
>> +            return -EAFNOSUPPORT;
>> +
>>           sk = sock4->sk;
>>           lock_sock(sk);
>>           ret = ip_mc_leave_group(sk, &mreq);
>> @@ -70,6 +79,9 @@ int vxlan_igmp_leave(struct vxlan_dev *vxlan, union 
>> vxlan_addr *rip,
>>       } else {
>>           struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
>>
>> +        if (!sock6)
>> +            return -EAFNOSUPPORT;
>> +
>>           sk = sock6->sk;
>>           lock_sock(sk);
>>           ret = ipv6_sock_mc_drop(sk, ifindex, &ip->sin6.sin6_addr);
> 

