Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879469;
	b=rHwQHBi/zxtzNH8wGgcTT1nQJZKo3yT+ymuYNaH11/34Nw5RnRmbCtdsdTBTzEuAESfr
	 9EFFDGqBLk7h/y71ZZen3unWi4PEWBZhkTV5uESOtN8zAkNIBIecKtPm4TOUxcoKkxLtB
	 YM0FRIbgaa+fhisb6Hsy0dFJl+QyNxAqaF5U7YuXvGcoq7QeevrNlyaMN+S/cULEbcY5B
	 gX2zcX+IDU6a/ASwEylEeqH/x4uvafYfwnDwjcs6yjkXqx0P/KW6Bk9AORYquzd3FEls2
	 1JB86Axk+VjtkhkaiGcN+Juf8PXezRFlQp0TnVlpyWY8I86UrCYIWexojarvnCDmDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
	b=Z59Fv06RQjA1xls4WGxPURmDjWflO5qmMVjwmrxb310JT6nVWl9hYMwpneAYD3Bk2oVn
	 1RPrE1veB/1T1qTmT2Hrw5Ld3Fuybgs7oDo6Zo8H/R+uBH9q6iDxFteI7pVqcGsPc872U
	 2m5a9wcs2TPnSfsDZZGPiF+49LOP5IT9m44wGrWMe4Ka4FvGUh0pXUHa10IspqoxvMWEQ
	 wwS0664DLqscdd0PAA03DkCHsHuu/uM84oYxVKJUuHQb2LNGyEIrndId04phh1eHssuuU
	 hpHKBCRdWXCVK4ZgqMLUFJG/nOzAEciNYbCyBMGxf8FzI+N7JUHMyjtfbYaA5w87zGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FhrDtk+b;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377BA606A684
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 08:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377BA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FhrDtk+b
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf49fea8a8so11453275e9.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 00:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798879467; x=1799484267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
        b=FhrDtk+bc2nWbJRg5PuUgtMxwK3DvWJrqtBZrKA1B4lCGOrBDMxtEBusY4GC3cJnhG
         w1/DYGgwJojxxQKbKkYI1tdbKrcnsblzXD6V5sjsUdnJFPXacybBna2AGhJCEBUP95WB
         oKGMdsVDRHuRi5fS7BoGtqOU7ancJKv1NgE9HgQ0pxL8/niv2Y9PlzroXcqeIqxp52fe
         iKM4ypZz+2W17ICMRYppGL8yRdRIuW8SRr0MOsOcRWvUdiLDpgTQgAwJ/S7Rq5UlJ88p
         MqvqvvTFrSRcayChEA1gT9r5cryKZWLHZP/dX5dcezmvr8XSwq/NakWCZFck2CcNOYto
         hSAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798879467; x=1799484267;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
        b=zkCfMckaMLfuZnJJTO4x9P3zyehFfcvV45QCl43dXtlFc8sIv6BYy8Ee4RwV4TyZod
         i+mTMYgaB2wGWq1KUA2w6dGN83RhbPoThAScqqYxzjTZXzEfyv0LLK5UXJ/GXq81uAyK
         ETuUuque/BRpoepNtomxmQNQIbOPuNfqcmwhq4SqGSu9VHhCaLPllLityU6Ayo0P0jLU
         k+iOkOb+LapcdH7vTYLYO+PPqnV9GEmIiCAX4JD1Tbx40IG0hlqzpd4iTCPjU92OEQj4
         QzuJgyMWgWuA9pKtYmvbnq+k/FCuaJOMNMVTHeOShg/Voyncb4+rLYMq5iGwVfbgMlFQ
         w/6A==
X-Forwarded-Encrypted: i=1; AL+hErEs/PILUJ8VtxDolkQczUc5DkdaDvx7VkyRXutKGQkrJtQtyc8eHkGT/smoCCf6mhj1mdwEZUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW/eomp3qjyyDPIYvGS0CWgmBofP1XMd6gBDQuJbtgUubHjBfr
	2CojWi5WnbEOAK3Ju2wdu6N1L/7D/5AyV1y6OIbL2uoLe8pTvE5C492AXLbfjzxVaLw=
X-Gm-Gg: AZFdTZcdrE/Cq8UG1iPLi139kWUUPte2bDlPsq84BrWQm0wevC4C/GdD30S/ZIZQsTL
	aFZp03GnOCxB2Hue1pJl3bCAYCTv8FSsbx3509rKpMIQyPYIT4BT14JQoY90TNPFiXOHvBA3Hnu
	KVFf/84M2AfX4akCZxB0gSaUc/aNoaxdFBbixX4CEj36hp7tWUE++zqqQD38iJQO2Hu1zGoatEW
	kJTFJRotPkDjNXA/ZMsWzWnzjR49cJJ6JbgK3bKtLv2kTvn6zeuswgdoLeSPz/1R+IRKWyH48ss
	SlOPLhJgb1vHcSg+ARby3sKceXlQ0+R0CKzZMQzjVS9+673Ei0KDjfKCOyKW7/4hmKbL65w1YS3
	UFtAslMERLfWo9H3+L3JajGu1i0vwJR0juk6SIKBn2medekf/ca5aaNiE4Zajr5aj81hlpjTgUh
	r6dVUSHTHQA9jYyA8Qk70gxp0RcOp84SP1uZOTuIbx6iyFOUBuP/8R6+MQZJwDVhPuEv/bRen3W
	n+uFcXXDeYA/1LDZ4+rUofX6UTJ4Rmg42RJUcqa+1in3Q0QC9+cDflzTK2hy9AcWQF9ZSIDtxBa
	RHtbAW/MVw8gwgnAZ913rhl6oXFqU/iMku7nat4Hhx49yYFuOzPFpBaUqL7/nVU05asdfKZ+56Q
	0qLL4wab82ke6r0+qEW7efvq7
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr525590955e9.2.1798879467085;
        Sat, 02 Jan 2027 00:44:27 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm920337015e9.1.2027.01.02.00.44.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 00:44:26 -0800 (PST)
Message-ID: <e2c29be3-9463-4311-bd82-a55720c1bdcc@blackwall.org>
Date: Sat, 2 Jan 2027 10:44:25 +0200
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
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before
 forwarding
Content-Language: en-US, bg
To: Nima Shirzady <shirzady.1934@gmail.com>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 bridge@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
 <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
 <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
 <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 31/12/2026 23:13, Nima Shirzady wrote:
> On Fri, Jan 1, 2027 at 12:10 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> Feel free to take it over and finish it.
>> Note that you might have to go with a simpler approach and always take a
>> ref in the beginning. Also there are many special cases (e.g. GRO clearing
>> skb->sk) that need to be carefully taken care of.
> 
> Thanks, I'll take it over. Get well soon.
> 
> I read your series and 7ae215d23c12. The listener ref was dropped on
> purpose to keep bpf_sk_assign() off the refcount path, so always
> taking a ref reverses that.
> The borrow-then-own way has a lot of escapes to cover: the redirect
> and netkit ones in your series, plus act_mirred ingress and egress,
> the forward path, and the GRO/clone/time-wait/syncookie cases. I think
> it's cleaner to just always take the ref so none of them can be
> missed. The cost is one ref on assigned packets, mostly SYNs to a
> shared listener. If you'd rather keep the no-ref fast path, I'll
> extend your borrow-then-own series to the rest instead.
> 
> Which do you prefer? I have a KASAN reproducer for the bridge case to
> test either way.

IMO always take the ref, it's simpler and fixes all paths at once.
Please target bpf-next with all of it, it needs a privileged program, an uncommon
setup where the skb gets queued after the assignment and the socket has to be
closed meanwhile. It will be a harder sell though, you'd have to explain well
all necessary details (the many ingress/egress paths etc) and motivation why we
need it. We'll definitely need more eyes on it :)

Note a few things to take care of:

- Dropping the sk_is_refcounted check in bpf_sk_assign is not enough,
   sock_pfree and skb_steal_sock do the same check on release and will
   leak the ref. Take the sock_pfree_ref patch from my set it also has
   the needed nf_queue and reuseport (inet/inet6_steal_sock) changes.

- It's not only SYNs, every assigned UDP packet will pay for the ref
   too. Please mention it in the commit message and add numbers for a
   SYN flood and for UDP to a single socket.

- Leave UDP early demux alone, it uses sock_pfree without a ref on
   purpose.

- bpf_sk_assign_tcp_reqsk borrows the listener through rsk_listener, so
   it needs a separate fix.

- GRO clears skb->sk without calling the destructor so that probably has to be
   handled before the skb enters GRO, please don't add checks to the GRO
   core. gro_cells is already fixed by 7a3ee12c2009 and veth is fine
   because of skb_prepare_for_gro, netdevsim still needs to call it though.

- It would be nice to keep local delivery fast, maybe you can try a
   no ref path as a separate patch on top: borrow the socket only if the
   skb goes straight from tc ingress to the local stack on the same
   dev (e.g. no rx_handler, netfilter ingress hook or vlan tag) and
   take the ref otherwise. I think it can be decided in bpf_sk_assign so
   other packets don't pay for it, but I haven't tried it and there are
   probably more cases to handle (act_mirred, gro_cells, xfrm?). If it
   gets too complex just leave it out.

Also check that the sockets actually get freed after close, for both
TCP/UDP, with and without reuseport.

Thanks,
  Nik
