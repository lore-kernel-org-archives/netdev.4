Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410100;
	b=XIb9fMMe964DatY16nT0pG70b4KKERZ4PINhxodVyGQQ4chc+PMwi637uSy4QmHCDMGu
	 7egM+ZUdJKUo/OJ35HHG8pJ3EAUDYgYT9T6ygpOpkbuafLMceShoQtBCmkKovfJ6yabpx
	 +HyMO9J0tmox23/sp9+yKvOp6uneH7r1OUpdxPNfac4i2ZJKTf3nbA6E5t/Ozj+6KU8SE
	 G3gv6sfv3O5u3zyamWLpdyUYxdQvXN1U8zncwMc8m+5qWd/ooNgA4SSjmf8eTmaPC/B6a
	 T+vFWX6QWnhCXORT14jweBNEzwpmadCTIZysms14s/5nv2S/K8mQwu8MppqHsIUGmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=k06UPbwuVpg8vrGkhHQCk5sZ/6jwb+s6pnUqRMExYwA=;
	b=n6WSrSpcafs2prWN2wA/YeG7j7X/WOXD6FVu//luz31PHIYGzVhc3sueJhtWDkr9i84h
	 3cUix4IVvf8SWGqv91EOrbfVYF+z+A90HKpYj8aWtsFwASlTv7/qGCzp6k6TWxm93h0E/
	 fPLlQuZGnpn2GvkWa6ToLwuYI2uGhxE8tgYvOdE/Nq8a/fzZWOgba5GqVkIu8q/1L8m1H
	 pabTy9iLldgogSUrq/oFMAq+IRsmLTBfXoiu65yZdPhJseX95yUoGYOsHb37m8JkMcC2S
	 C4HpLAYb2NLa4vutraUhL6wcHHlAYBNNAisEwscdMefR0f1DV0YSM6Yj0xjxg08LZRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngmrvj4k;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECDD606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngmrvj4k
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4013073eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410099; x=1798014899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k06UPbwuVpg8vrGkhHQCk5sZ/6jwb+s6pnUqRMExYwA=;
        b=ngmrvj4kk/zinmFifmJyfHrLpJgpDdSbnQFsXF972Ng4pT66noX3AMuEd+kmt6AIMj
         saGJXCe2I0gJVsGrMQ0ro4SKCLZFmrq8mCilh77EJKmY0LZGggKT2Y0PdHTgy8JVK1qk
         8PaGore6OjfxmMaBuLgvcR1qJ9x8dhEvpRlJs5+MTp1zuHF7RnosN2oxhrymDnEIButQ
         TYRu7AOzUiiWqAwmZycxnTGiJ8VnAw6/cNCKbMxQay+zAZ/xa8ME20aNHvLAuBWnbzDo
         iNqccVClklElsfaHJnQQ2HMpgH1+gD44klrJw+D85nhqSS3ZHlgEkK2AQybYQs/tWoWS
         x2HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410099; x=1798014899;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k06UPbwuVpg8vrGkhHQCk5sZ/6jwb+s6pnUqRMExYwA=;
        b=GuT2C404dGfP6aC6XS9xuRKVpdRSZAr2Pk+qkNk3aguc55wiaWqg9DdKxn8El0jztx
         eq3LS/zDLh7fvov6EscF3/8nGitUi6KpFG0Uk7apEdfhyPOs5HtQR/GUl0u+HS8u114/
         WymTAciHnmrS5uixyQwRwtuXObbzFZKIpMamFt0Aj47HKbm8W37F+mt2Xi1lvhWAkjvQ
         nohpBXw+aR808s+vbDsRK0uhy/dwIvs3UlF310WntwKSXt0eLmzZ5lwWLoABh0VnKjnp
         JMAjJAJAGRS5amyOsANiILT014ZTIYuxvdJ613rTfEw5igZ/Z7bPYkAIWzapugaeQXM8
         n3mw==
X-Forwarded-Encrypted: i=1; AL+hErFoq29u2uWHOZYEIo/plCnrTuODb8o39d4Ecz85DbJ5GFJTR4Vb66/brE4cWZua0IIwkub6Imw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg8k+M0Pkr2A6J81YzfsBwDvYvcq+saZCJZA8rM92I1Pz+rWQr
	yqhyZ1q4Bkmx6sUuL+/OUDxRgB6ArsLX1srGoRqneCDdGVi5ISLmBjaJ978YLtXXECVMkQek
X-Gm-Gg: AZFdTZfiL5GltJpLMQJd+45ctNFW77N0pGfVzoWW8dFDipcar/EpSw6QLIwxUNUohIi
	3RkNdv0Q9el+WU5OKAsblGDmdi91LzTgICJ9ykoJvTbT3eWrUqGp54Fqh1PKnjy6PmEDmZmX78S
	z1ppOWogVL0qFhD99qK4OUJrYi5B4dkGWrxZIamq0MWii0vRiEvtJM9bBQVkGdhEJum+ugcHnJU
	rCTm1Dqb9M7BGC0EfC4Dpw7D9MwWK9gnv7okGrdsg5s5jyajOoulsJf6C0rYSgJcgA9YLJa3RmT
	+OchILD5ubSaesfC36GdKNecZ1RV/tUZ4S8ANePRdbT/Te8EHG0C6PrwaPnpwCeqKwxHkveUF+N
	EsmAIdsttTnTVPDqpjmD+w7Yhc3cX2Jn550YQ7Db4PFLPFdd9VUw4OEGXWbZzSF8K2Lu/Og1Cem
	5z5wzQV8cRB6AIG/gPNObx4JZA02fBMV0U1V038mOhe66oA+UUbXELxjXx24CLpg3Q/HiRCs/C2
	e17iz8ReYdslj6oa1cau6rUutGm6uoFwU6nF1Xxx/GJbXrwWSz9gKh87ZmFBGGDMhpY3mSOh829
	UFRV+FpRj1upCi3bHiBZp8clroAV+TmFBMh6HbtSU0ZaWcRPdLA=
X-Received: by 2002:a05:7300:8181:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a5769b765mr2010884eec.20.1797410099016;
        Wed, 16 Dec 2026 00:34:59 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm11219301eec.1.2026.12.16.00.34.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:34:58 -0800 (PST)
Message-ID: <a50ec116-7042-4ab2-bb99-b70cf33ef21f@gmail.com>
Date: Wed, 16 Dec 2026 17:34:53 +0900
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
To: Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Edward Cree <ecree.xilinx@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Antonio Quartulli <antonio@openvpn.net>, Jiri Benc <jbenc@redhat.com>
References: <b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com>
 <36b00371-f6fd-433c-b829-75c3538ce3a4@linux.alibaba.com>
From: Wentao Luo <luowentao077@gmail.com>
In-Reply-To: <36b00371-f6fd-433c-b829-75c3538ce3a4@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/16 at 17:13 Wen Gu wrote:
> 
> 
> On 2026/9/29 20:22, Wentao Luo wrote:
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
>> ---
> 
> Hi Wentao,
> 
> We hit the same NULL dereference in vxlan_igmp_join() during interface
> bring-up. Your patch looks like it would fix our case as well.
> 
> Are you planning to post a v2 addressing the feedback on the Fixes tag?

Sorry, this slipped through the cracks.

Yes, I will send a v2 shortly addressing the Fixes tag feedback and
Cc you on it.

Thanks.
