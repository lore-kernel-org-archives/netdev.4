Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408835;
	b=j92uPYVdYeUD73eVzLMCSuUH5wQaPGrz4zmnM0GBFzkbqhPfPZLu9W2Y9ggirnGHtWix
	 oq3O4G6cZTB5cCqMRD/fvts+Yta5fyIcBIfqOPM97eqenYmRY1qJ3FiF/HSHd+3uyZKpW
	 MCAgyENhQ2SgLPllx7avOLJLzQCn3UhdyMPfSqIdso9F5B6WWFuQXBvYdectYY1ymeDwe
	 NpT06kNrZLMpbnYqzViBifgWstQH7PlabqB6Y9g3OnN+gV0TnN4B3LnI9ciCKAoG4ISYt
	 Bk9XYJOn+vq0QLoI/B412L8Bva1aZiGeGIyK7py8yk9sWTr6gI71PYD4VHXswrZA1/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408835;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zsIWwVkLfxVhMi/KSB3XI6t5/04VLGS7aFa0hO8qUvw=;
	b=SSYSHYTlMHjt0dEYHOshaAPr3W5oYP25lrrdHtM9nMzSG/NiN6hynQj2uYHU/d5nSTxv
	 GbP2+tVY9m8AdXpxbWG5ySn7e2F7B74oYLwhZp4aibcR/PA48PWzXKZeaLgaM+FkC5wsb
	 DvUQUpvPejA/ReayomstbVJd7cCzO8MWxmrtLWey8dDKlnVTXBb/c2HxQxKTrx6qN4lR7
	 /qgxj4ZY+WC9aI5wBDvyvm7FE5NQyIzGzisnVGWKG4Z/aPoPTJL4ao5rcLP7AvEqE6T9j
	 a9LJMg15aJq3qB3nZI1phh23SxQ29OEM3pXQFxmGoTQzLVwX5WHO27X/uz1PQzBPLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KXBhWCeP;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07E8606A336
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07E8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KXBhWCeP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797408830; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=zsIWwVkLfxVhMi/KSB3XI6t5/04VLGS7aFa0hO8qUvw=;
	b=KXBhWCePD3vYHKFWv0YppSfXAvr8s3P4kXcz4APpfMGpfr/CgWhJ1Z1fWENsueuFZPkjNb7rbRm6YXI3R4foSZBT/0vZEdqxo4TXYGa8ksAghne4u2fhQO+Q4ahenvlJ2/U/zBEHEIJAFLgmpIQi9wsPrMgH3yQod+ZnSvK8sU0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R501e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=guwen@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XHXXHZT_1797408820;
Received: from 30.221.131.198(mailfrom:guwen@linux.alibaba.com fp:SMTPD_---0XHXXHZT_1797408820 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 16:13:49 +0800
Message-ID: <36b00371-f6fd-433c-b829-75c3538ce3a4@linux.alibaba.com>
Date: Wed, 16 Dec 2026 16:13:40 +0800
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
To: Wentao Luo <luowentao077@gmail.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Edward Cree <ecree.xilinx@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Antonio Quartulli <antonio@openvpn.net>, Jiri Benc <jbenc@redhat.com>
References: <b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com>
From: Wen Gu <guwen@linux.alibaba.com>
In-Reply-To: <b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2026/9/29 20:22, Wentao Luo wrote:
> vxlan_sock_add() ignores -EAFNOSUPPORT when creating the IPv6 socket
> of a metadata device, so the device can come up with vn6_sock NULL
> after ipv6.disable=1. A later IPv6 multicast join still uses that
> socket. vxlan_igmp_join() dereferences it and oopses.
> 
> This was observed on an external vnifilter device by adding an IPv6
> group while the device was up:
> 
>    BUG: KASAN: null-ptr-deref in vxlan_igmp_join+0xb8/0x18c
>    Read of size 8 at addr 0000000000000010 by task bridge/729
>    Call trace:
>     show_stack+0x18/0x24 (C)
>     dump_stack_lvl+0x78/0x90
>     print_report+0x468/0x5cc
>     kasan_report+0xa4/0xf0
>     __asan_load8+0x7c/0xd0
>     vxlan_igmp_join+0xb8/0x18c
>     vxlan_vni_update_group+0x2b4/0x390
>     vxlan_process_vni_filter+0xfe0/0x1750
>     vxlan_vnifilter_process+0x218/0x270
>     rtnetlink_rcv_msg+0x1ec/0x514
>     netlink_rcv_skb+0xc0/0x1f0
>     rtnetlink_rcv+0x18/0x24
>     netlink_unicast+0x4b8/0x558
>     netlink_sendmsg+0x2b8/0x584
>     ...
> 
> Return -EAFNOSUPPORT from vxlan_igmp_join() and vxlan_igmp_leave()
> when the address family has no socket. The same leave path runs while
> rolling back a failed join.
> 
> Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
> Signed-off-by: Wentao Luo <luowentao077@gmail.com>
> ---

Hi Wentao,

We hit the same NULL dereference in vxlan_igmp_join() during interface
bring-up. Your patch looks like it would fix our case as well.

Are you planning to post a v2 addressing the feedback on the Fixes tag?

Thanks,
Wen Gu
