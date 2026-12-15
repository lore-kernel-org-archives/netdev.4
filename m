Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324705;
	b=ipWyZ25wWPaO8TcWKdpDC1zRd9L0lIjDlZh2u5TH39bmhkiKDRiiDVL86kbpzS4mTRR0
	 93a6dNW1SyYydjgRf0ecAoNdorH0HlGqgueMFRuEnQ0PGES3GJ3RbDKwVnn/gRJvLApqp
	 zxOmUt9Q2T530jcnGsKb0Kjt7GXK6Zo4CueQMjOfxpMcego8PsY717KepxeQKtkHGG38S
	 S6ABkmTKQWlh4vrvQVfOFlua3Gf8uvNysCFlLSi3qQhrYRRjAbrSxMxiCO43E53u1dOeG
	 ytSPShn+T2jwvFB3UMReehfxIdczLcScLq7Rj7/Lz0dzpR9NsKz9aekVjWAq5/CLbEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=v77UgAGgEdcYazYILAM5+CfU6DLzN1XiCsTfDI81p5A=;
	b=Y5rHmMJhrhXxWINjYThJ0HUpnFCdLGnLBHmVvruXC0vfB5Gap9V0S2IuuAFC1KRTwQK7
	 cEToEYul/cWDIy5aR+3FEr7n4OqOEqDF9zbQ4xtpAlHP+4L8SsUktXdcT+aNJ02S0Yi4h
	 izNf9PVDj7IT8NPyfqTNFs3MwIyHEpPrOOX36ZbfMzO2cNTv1/GKuXOFvoL4clQVboHW3
	 5xRWtkDxFondL3XuzqYFAzaLu5WJCeFKiyctgwkOQcbZno8GPR3g+A5R6zhPmuZ8xp9Oo
	 tCUTDlX7rlGs21yHJD6A5KjBjvBWOjdUtfgPUCZn0dNOrVt+AOm2VSGtIfNZZWk9WYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=BETwwfNU;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78504606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78504606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=BETwwfNU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so3466275e9.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797324703; x=1797929503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v77UgAGgEdcYazYILAM5+CfU6DLzN1XiCsTfDI81p5A=;
        b=BETwwfNUPcmaTn3pB4WbTYUVvDzepyccabSkBLgISyB5Hgw9Kc/a1GcEzmzmFQyQIv
         hspGVUjN8uykGbQ6wrfCyOZqhdywwOPA/UP2GOHz9hoUn3uSp/cC12LjAe4/JfjLU//i
         5n/wZwxM1414CBvWrPJydJRz8n1OZ6F/WMUTFr11oMH+xAXWo9psvTiNF5ocFBvMReW1
         yQfdo5QNwOkU8Aj51R2UK+3EF+6In4a7svebxPskjHqFpD+shTPqdOIHp+LsrwJKaRYs
         iTs7v5u5UIrWvav1/KAx8TNPA1xLiW5J6/8Y4KcXCKsIzf7vt6njoS8aRD+aPg6Ac5DR
         mAuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324703; x=1797929503;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v77UgAGgEdcYazYILAM5+CfU6DLzN1XiCsTfDI81p5A=;
        b=ZN7WTgXa4Pk6Teiads3kj7AjCeoeSKNG2SvaRI9N9ilhKOjthAelXb4F7Hw12TdFXZ
         hMpeYpjexKFzgg1506zxjY5/NFt4yWdXQbYAFHyabG7zENq/QOnNr4DW+X87nY1xtJII
         wd2UloonN9eVN5Rw8DAD8yg1sQVBX4G98FEr+3Il1UjopUwLeBUk2NJz1p4DcBKW43iK
         1BfKrDIbq04p3Cd6KUeTuEzZh20ulpotckHMGzESpLdtfZ0ig3mGf1t5Ddbb+KbXvLay
         F3/CsOH1GzpNW+IFApQVKo1PM4iwtJUFO87c0hau9WLbRQrcCLXNxn1LhKbZae0afN5q
         6JYg==
X-Forwarded-Encrypted: i=1; AL+hErEEvXly/i88/yODTRvRSdfRR5srP8tvtBtEexd+wzKUmjGFhndNROpMMhgk7/2w6flpouWs4Yg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vXzEsElEABv+jgP251r3bX2yd8qPW1nOfHE2/dfNc1pUcAOyt
	J/36NZHKqLFafPxX0lqxJ1O/5E/boZf1v19uVXUpk6qnT/5ZaA12cl2SQX8T8ulqWSI=
X-Gm-Gg: AZFdTZf3mIYM54+naMf0IZcIlleQeiISjvLLBPc8taNaHuilxsOG1wwzGDoTW/wJ7ea
	dRGbktHZk5DA53JKeevi5/o23lqMS0RHgxlVqHgVMV2T00y379g99wj5+OxiHhm71FBhuDOaLEN
	hAt8eBi9TqUktLufWUAmnCTiF9cyd58awoqMut9RV6GraQ0ZyVhxbFFWpdQRmD5O+2Ymgxbp3O2
	cMbGRrJ/EDTFfp2Vd38QETHt0bmgTYma4R8rlI7lyAY4CYsMEI9YNQ75Ayvb3HGIGxTa7h9ynHh
	upYF1EM29T5inAKfNic6Ne5FqId+wv2uSvpliLKdy+ppTUFi/K8fFerWcK7X+FOqKBuQR90vvjF
	ixF7IUJSm7LjJECzz8CGtn9tqfx0PcjSCGBzRavRJH51HdpugRsECxhSarr+fNvyAOJvhzDh5MZ
	4j/UCl0YQiFmE5D0QL+wqnpRBRr9CD9FzK4MlV4eFIC+JaKF55F4+BZ4UHWtkNsol05k+uojwPu
	b4ibE5J58M/f9Sj752JdmgbA8LyFGctqN9PqmZSgldkld8JJ5AUGfrEShKl4NyAYwZsbfrHLTjR
	s/Jg2yk/EYApAQgcRXQjry+q3bxNk2rQ6Zmy03Mzrq+CayiLb/kjg3hHHxo=
X-Received: by 2002:a05:600c:5246:b0:4bd:8168:edb4 with SMTP id 5b1f17b1804b1-4bd8c50829bmr20825965e9.35.1797324702495;
        Tue, 15 Dec 2026 00:51:42 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80c025c0sm65965525e9.3.2026.12.15.00.51.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:51:41 -0800 (PST)
Message-ID: <eeaa1d99-0173-4ee9-9fb3-11cb29032ce0@blackwall.org>
Date: Tue, 15 Dec 2026 10:51:40 +0200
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
Subject: Re: [PATCH net] net: bridge: switchdev: remove an FDB entry the user
 makes dynamic
Content-Language: en-US, bg
To: admin@wizle.tech, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org
References: <20261215-br-fdb-dynamic-v1-1-ef29044e513f@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261215-br-fdb-dynamic-v1-1-ef29044e513f@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 06:35, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> Since commit 927cdea5d209 ("net: bridge: switchdev: don't notify FDB
> entries with "master dynamic""), switchdev is not notified of an FDB
> entry that the user added as dynamic. The user can also turn an entry
> that switchdev holds into such an entry:
> 
>    bridge fdb replace $mac dev $port vlan $vid master static
>    bridge fdb replace $mac dev $port vlan $vid master dynamic
> 
> The second command clears BR_FDB_STATIC, and from then on switchdev is
> told neither of the change nor of the deletion of the entry when it ages
> out. The driver keeps the static entry it was given, and the bridge
> keeps reporting the entry as offloaded. On a locked port, the switch
> keeps forwarding frames from that address after the bridge has
> forgotten it.
> 
> Notify switchdev of the deletion before an existing entry becomes a
> dynamic entry added by the user, as br_fdb_update() does before an
> entry moves to another port, and clear its offloaded flag.
> 
> Tested on 6.18 with an RTL9301 switch and the out-of-tree realtek DSA
> driver of OpenWrt: after the replace with "master dynamic", the switch
> no longer holds the address, and the bridge entry is not reported as
> offloaded. Not tested on other switchdev drivers.

Generally we don't care about out-of-tree drivers.

> 
> The cause was traced, and the change and this message were written,
> with an AI coding assistant (Claude Opus 5.5), which also ran the test
> above.
> 
> Fixes: 927cdea5d209 ("net: bridge: switchdev: don't notify FDB entries with "master dynamic"")
> Link: https://github.com/openwrt/openwrt/pull/27135#discussion_r4816632623
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
> A copy of this patch sent on 2026-12-06 went out through a mail relay that
> kernel.org refuses, so it never reached the lists; some of you may have
> received it directly. It is unchanged apart from being rebased.
> ---


A similar change was posted in November [1] and it was rejected
because of the same kind of race. The fdb flags are not protected by
hash_lock on the data path: br_fdb_update -> __fdb_update runs
under rcu only. When a non-sticky entry moves to another port it sends
RTM_DELNEIGH for the old port and then calls fdb_notify(RTM_NEWNEIGH),
and br_switchdev_fdb_notify decides what to send to the drivers from
the flags it reads at that moment.

If that happens between the RTM_DELNEIGH added here and the
clear_bit(BR_FDB_STATIC) further down in fdb_add_entry, the driver
gets the deletion followed by a static addition on the new port. Then
the entry becomes a user dynamic one and its deletion is never
notified, so we end up with the same stale hw entry this patch is
trying to remove. Sending the deletion after the flag change doesn't
help either, the data path can read the old flags before the change
and still call the notifier chain after us.
    
There are a few more issues:
  - NTF_USE is not covered. br_fdb_update with BR_FDB_ADDED_BY_USER
    turns a learned entry into a user dynamic one without any deletion,
    so drivers which install software-learned entries (e.g. DSA with
    assisted learning on the CPU port) keep it forever. That
    contradicts the commit message which says the deletion is sent
    before an existing entry becomes a user dynamic one.
  - Clearing BR_FDB_OFFLOADED here doesn't stick. Drivers which defer
    the work (e.g. DSA) set it through SWITCHDEV_FDB_OFFLOADED once the
    addition completes and nothing clears it on deletion, so if the
    replace comes before the pending addition is processed the entry is
    still reported as offloaded.
  - The deletion is now also sent when a learned entry is replaced with
    "dynamic", the commit message doesn't mention that change.

A proper fix needs the flags and the switchdev notifications to stay
consistent with the lockless readers and this approach cannot
provide that.

Cheers,
  Nik

[1] https://lore.kernel.org/netdev/20261122192118.1204290-2-julius@bairaktaris.de/

>   net/bridge/br_fdb.c | 13 ++++++++++++-
>   1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
> index b601245ad923..d73478c6942d 100644
> --- a/net/bridge/br_fdb.c
> +++ b/net/bridge/br_fdb.c
> @@ -1262,8 +1262,19 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
>   		if (flags & NLM_F_EXCL)
>   			return -EEXIST;
>   
> +		/* Switchdev is not notified of a dynamic entry added by the
> +		 * user, so remove what it holds before the entry becomes one.
> +		 */
> +		if (!(state & (NUD_PERMANENT | NUD_NOARP)) &&
> +		    !test_bit(BR_FDB_ADDED_BY_EXT_LEARN, &fdb->flags)) {
> +			br_switchdev_fdb_notify(br, fdb, RTM_DELNEIGH);
> +			if (test_and_clear_bit(BR_FDB_OFFLOADED, &fdb->flags))
> +				modified = true;
> +		}
> +
>   		old_dst = br_fdb_dst_read(fdb);
> -		modified = fdb_update_dst(fdb, old_dst, dst);
> +		if (fdb_update_dst(fdb, old_dst, dst))
> +			modified = true;
>   
>   		set_bit(BR_FDB_ADDED_BY_USER, &fdb->flags);
>   		if (test_and_clear_bit(BR_FDB_DYNAMIC_LEARNED, &fdb->flags))
> 
> ---
> base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
> change-id: 20261215-br-fdb-dynamic-0736d33494ea
> 
> Best regards,
> --
> Anatoliy Oleinikov <admin@wizle.tech>
> 
> 

