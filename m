Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471605;
	b=bhxw7y4ymT1d30dzRINSoC2FcBBwdpC4jdoUoTQOWV1i8XNEttbslCNrOd1ouBkn54UO
	 CJF1X6EOSf0RPX6TPFhq5eGlljPu+aC7odghOllp/ZiyJz7tA+du9toQ0CPErcyOZ8Jaa
	 K9MEpE2mZPQJ3bOlKO/DenWYqH/UvKfCLjXhA+Fm9FLy4WOdb/vshM4N9EzCGRXUbgzc2
	 8cbam4rlNkX5iF57dTIOY65o+ehFk5vJ8PHKkemfzQZ44LSbIiY2s1qNEkzqBcK8dcVQf
	 NGojf4my1O7JnqFGQ9mG7kSozGdwFuE0wiNU1l5jr+Piy/P1D5ADLf56Y1j3zkyVPTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MHZ/3sHRWFUUp690Q+gVHQOyUY+Dx0gxm3vFWJQnPyw=;
	b=MTWzohWdn48YLeMZ8WC4tJII6bz9Hcm3HKrk5b5dG2x7FA/n4YMcR8QGDD2Olr96kM4e
	 OY5uJWz3G3zkswguh95Ras3j2evzDxPX1QHxILdGOd/hvOwJ0To/PgBmuNUxoY+/Bo45k
	 RabAf2QY41vYXZYJVWsP8KyeovFzvB/uMIK8mRKKREmsbpbGAJerr1/WA83nDo4z64uym
	 FuYPQtG2XaBuq5YiP0Cihxr/0b8vzhJ8bHb7CO43GlUbWddb+G6BoqHTwyA2T+tBIXT5S
	 2enOlfcHvcD9AxAz1kEVLRzx6pu7vLeOOWNhZ/XCvMGD4FUNrrnBsrFTk5mcZ7M/tdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="Ok/mwYKJ";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E391A606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 15:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E391A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ok/mwYKJ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so46385525e9.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798471603; x=1799076403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHZ/3sHRWFUUp690Q+gVHQOyUY+Dx0gxm3vFWJQnPyw=;
        b=Ok/mwYKJUKbYcF9Pw7/epZ/Rvfz+SBU4u25HZ8QuBTkFFZst5a89ndBhnpHmeVZ6rR
         sQs6eETaHt+8qHQ+s0bFUVsJeiVSd63GyJpvz8HfsrsRhWAWAt61wCX5txMnPY+NM13U
         0UJ0b4b6/zE4CpjzQSgyh1sNa8y/SUgf4Y/O3q4htsEWlse4BEJ21jw3yByNVcaHfXfF
         OxJ1zz8YG9YgVTLSpShH1TJhx+cueyi2hGBABZ5FCiG1sGIS3wdbk6+KsWTZoyttzHfj
         aQkjF7SIIlO4r46UROuwyf8KIFxUAMaTndA454Iq8zFA/2O9lGYM5LkFn7jOTEw6jA5T
         SOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471603; x=1799076403;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHZ/3sHRWFUUp690Q+gVHQOyUY+Dx0gxm3vFWJQnPyw=;
        b=u005trxpxfa8mPDjmeYzmpawtveLRijdG4hah4Gr3h01BNHd14PGNdKQcCsbq6HhBB
         pqc3nh1SN4GkE6A5TLt2JcoxnykzzCdzibygiUmwKdqZCcKFjNNBRpm75rlMWsliycKG
         RJHDjWBinx4FHGaUcq2LHd+z18DTZZV2DDYJz7TCkUTELHVULvxRLMukk4lfGl7r/AwC
         zr2nY0tL8X7brQdU/K6YTCs9g+ZwNn/65Spqx1shLhxFiem2xhRYw3oJO0LJpKTPH0cB
         hPR5zLCPImBrOny7QX4OCWZi3cZhI0+2TEMejZC5h0tLGK9DKYWohEgWFShnZbP3X+2U
         llcQ==
X-Forwarded-Encrypted: i=1; AL+hErHOa4OGQ9YOEhjyzC6/8O1zE5gNKH2EG3fGrUPfvYittzonO5dGCkKCPkGiw2TGgd6CA7Rd+3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqAkk/Dov7g+pgIQ1VOU3VxSsRw1jj/hc5XiDfkxzNURLXEL0o
	PNOT2802STZy4ND5g8LjS9p9pAVHJsjqplDnTBFS5RZBPX513d+kWeYbHG1+uk6UsRE=
X-Gm-Gg: AZFdTZdpGQWdoUE2TpYTl/YqgKtKKbEqbHUDZJnzwiyYun4Wb06QlP2IlN+AbvlbO9a
	f9P3O82cIGhwP7Oc6GDPtV6e8vtNS1iLND/qEjKFAjg6CS9TRvsIyExL74R6vGXlUr4RK/y4MwF
	nY9EP5Bph7yQ3wIM76KUGU6LIdkdw0BMbz7ZI12AuE6qJmEErmIhylr2UFlEopkE/2imdzHQCkz
	/Yu+ZexYuXpeYEoHyLIljZWuTmZSs48/YsZrTG989Ld3SKs27PEzXxrEvUcabB44/xDyApK6O3Z
	qOuKCbYjxBFSy/8V7SV9QglVKme666ZV6jx2c90E1qdlGCv2WPghcrMVXEw8cRQcZrK9GfigRzP
	ABC74mgBStDRgckI+2lhQlt403qzc5fb8450GR2Bxs9V/P7ZRvoWdfpGHn/QiZ69UjN+9Nmo8km
	j4nODZMrNFUaSQF89V0NqK5bt097ZGGx82O4oKx4XLbocdzS1diFYt+/a1CeULpG9H+XiXwE93H
	+TxrZngXZhWK+E/n7n+CnnXANx6I+KiJCdgaI590BFEcP1i3bGkpy1MMqUxqwoerpxnwTi9W8DZ
	soJzMOm9QiJR7L1q0lWxjAhqKkq6gJ15tPhR2ngz4BOTn3UPlYkEmg0=
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr349777555e9.8.1798471603292;
        Mon, 28 Dec 2026 07:26:43 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm522667335e9.5.2026.12.28.07.26.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 07:26:42 -0800 (PST)
Message-ID: <5eec4f5c-1d75-4e3a-b7c1-933217f717b2@blackwall.org>
Date: Mon, 28 Dec 2026 17:26:41 +0200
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
Subject: Re: [PATCH net] net: bridge: switchdev: continue MDB deletion replay
 on error
To: admin@wizle.tech, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Cc: bridge@lists.linux.dev, Vladimir Oltean <olteanv@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>,
 =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>
References: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 12:10, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> When a port stops offloading the bridge, br_switchdev_mdb_replay() replays
> the deletion of its port groups and of the host joins to its driver. The
> replay stops at the first deletion that fails, and delivers none if it
> runs out of memory while it collects them. The port leaves all the same,
> as nbp_switchdev_unsync_objs() has no use for the error, so the driver
> keeps every entry after the failed one, and nobody deletes them later. On
> DSA these also hold references on the entries of the CPU port and of the
> DSA links, which then outlive the last member of the group.
> 
> Stopping makes sense for additions, where the error fails the offload.
> There is nothing to refuse in a deletion, so go on past the ones that
> fail, deliver what was collected before an allocation failed, and return
> the first error at the end.
> 
> Fixes: 7e8c18586daf ("net: bridge: allow the switchdev replay functions to be called for deletion")
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
> This was a part of patch 2 of the mdb-pair series [1]. The other part,
> the replay with multicast snooping disabled, is dropped: Nikolay
> Aleksandrov pointed out that it breaks lan966x and mlxsw.
> 
> [1] https://lore.kernel.org/netdev/20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech/
> ---
>  net/bridge/br_switchdev.c | 33 +++++++++++++++++++--------------
>  1 file changed, 19 insertions(+), 14 deletions(-)
> 
> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 10f3aea6a..dafde15d3 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -703,7 +703,7 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  	struct net_bridge *br;
>  	unsigned long action;
>  	LIST_HEAD(mdb_list);
> -	int err = 0;
> +	int err = 0, ret;
>  
>  	ASSERT_RTNL();
>  
> @@ -740,10 +740,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
>  							 SWITCHDEV_OBJ_ID_HOST_MDB,
>  							 mp, br_dev);
> -			if (err) {
> -				spin_unlock_bh(&br->multicast_lock);
> -				goto out_free_mdb;
> -			}
> +			if (err)
> +				goto out_unlock;
>  		}
>  
>  		for (pp = &mp->ports; (p = mlock_dereference(*pp, br)) != NULL;
> @@ -754,23 +752,30 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
>  							 SWITCHDEV_OBJ_ID_PORT_MDB,
>  							 mp, dev);
> -			if (err) {
> -				spin_unlock_bh(&br->multicast_lock);
> -				goto out_free_mdb;
> -			}
> +			if (err)
> +				goto out_unlock;
>  		}
>  	}
>  
> +out_unlock:
>  	spin_unlock_bh(&br->multicast_lock);
>  
> +	/* A failed addition fails the replay. A deletion cannot be refused and
> +	 * is not retried, so deliver as many of them as possible.
> +	 */
> +	if (err && adding)
> +		goto out_free_mdb;
> +
>  	list_for_each_entry(obj, &mdb_list, list) {
> -		err = br_switchdev_mdb_replay_one(nb, dev,
> +		ret = br_switchdev_mdb_replay_one(nb, dev,
>  						  SWITCHDEV_OBJ_PORT_MDB(obj),
>  						  action, ctx, extack);
> -		if (err == -EOPNOTSUPP)
> -			err = 0;
> -		if (err)
> -			goto out_free_mdb;
> +		if (!ret || ret == -EOPNOTSUPP)
> +			continue;
> +		if (!err)
> +			err = ret;
> +		if (adding)
> +			break;
>  	}
>  
>  out_free_mdb:
> 
> ---
> base-commit: 9b5851b2827ebc361426082874a1d274aa989799
> change-id: 20261227-mdb-del-replay-15b8ccfa2621
> 
> Best regards,
> --  
> Anatoliy Oleinikov <admin@wizle.tech>

This looks good. Since nbp_switchdev_unsync_objs ignores the mdb
replay ret value, can we drop ret and use err throughout? Keep the
early exits for add and clear err after the replay loop. Del will still
attempt every queued entry, including those collected before an
allocation failure.

Something like the following (against your change, completely untested):

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -703,7 +703,7 @@
 	struct net_bridge *br;
 	unsigned long action;
 	LIST_HEAD(mdb_list);
-	int err = 0, ret;
+	int err = 0;
 
 	ASSERT_RTNL();
 
@@ -760,23 +760,17 @@
 out_unlock:
 	spin_unlock_bh(&br->multicast_lock);
 
-	/* A failed addition fails the replay. A deletion cannot be refused and
-	 * is not retried, so deliver as many of them as possible.
-	 */
-	if (err && adding)
+	if (adding && err)
 		goto out_free_mdb;
 
 	list_for_each_entry(obj, &mdb_list, list) {
-		ret = br_switchdev_mdb_replay_one(nb, dev,
+		err = br_switchdev_mdb_replay_one(nb, dev,
 						  SWITCHDEV_OBJ_PORT_MDB(obj),
 						  action, ctx, extack);
-		if (!ret || ret == -EOPNOTSUPP)
-			continue;
-		if (!err)
-			err = ret;
-		if (adding)
-			break;
-	}
+		if (adding && err && err != -EOPNOTSUPP)
+			goto out_free_mdb;
+	}
+	err = 0;
 
 out_free_mdb:
 	list_for_each_entry_safe(obj, tmp, &mdb_list, list) {

