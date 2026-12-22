Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930709;
	b=2UIGm+0inJFsJx+iYKIOfjdosgaG03SoBvAz8PMFP2rbUkW3grSmv128USzHQN3nozpg
	 TpIWV8nRflom8OGFF3dYCE8uml4mR2q2LuzFNBg8yL5DIOjCAkO2FgaOdOTr8/8wZ9FIr
	 YNfaH3Wcod+mbKx5gcp9qjXU8wHfKEzVeKfZ1rIXAjuvicGxnITGVP3kV/0ZT9VVAkB2a
	 OB5wXZ1YEgTurYeGjWrJeCBGkbXWlOBYTNRBcMVFuzzf2yuig6vtBGyIlnGlOHMeC0R1q
	 teHJ2H2wbpF9tsTuMWCIJ2RdumdRKE1VptHrJul/eJExcCBGoxQy/bHaPKTLW9KiW5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930709;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=n9jeIREjGnKSxEkN+mL94Fj8QqMkSfAVPjaH30WeYmM=;
	b=1B2m7HnPh6J1yhQH6w69LbPBow5u7lb2B3b+cxxg+71rsvUlBC+e7f3ZUKSviSYAE67f
	 011rW1q06D7sRkVkJuccQaPNUsyoJmoWvx0QmJNddlfdbmv3qoa/v54a96NaReJuj1FTy
	 XyGH+capZfCsEx1IxLeZulEGzVLE9E0Rqjjultw1rui9mB1hF5Tn+tNpWVj0RJf5dqbD+
	 +bdv49aFswfA1+TLEoJGMnozg8npToNcir13g2uuXZdL6kW59f83zzzVtCxtJmPlRJDjw
	 S5avXkBfax3kT6xGNXCWfZdUSL6c338BBZ/Pg85KAce1b723GYFZzRozoytEEau1stA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G+oRcfBf;
	arc=none smtp.remote-ip=91.218.175.140
Received: from mta0.migadu.com (out-140.mta0.migadu.com [91.218.175.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDE0606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G+oRcfBf
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yhcmQ1on3HEZfbQdXP0zGqs0xLygBZPpNz2oZg296Xo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797930706; v=1; x=1798535506;
 b=G+oRcfBfsDrhSMTEpcfnpgnbfsd0vqOtNdgWPKxr3Y6637+G02kEW891xKU3pLdVwOExWh7e
 1QjLNHBOAXSth58oPBB05JqzucpzXnllOdOaSEWoAHEm9QQmTTHLZe7lvhKU0vGbTtQq+5ghr07
 Qid9y13HbY+Vu/PxO/5AS4lA=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d00df2c9cf4a40ad;
	Tue, 22 Dec 2026 09:11:46 +0000
X-Mizu-Trace-ID: d00df2c9cf4a40ad
X-Migadu-Flow: FLOW_OUT
Message-ID: <9a6bfbf2-bed7-42f7-b7d4-2082194e068a@linux.dev>
Date: Tue, 22 Dec 2026 17:11:39 +0800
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
Subject: Re: [PATCH] amt: fix TOCTOU use-after-free in amt_err_lookup()
To: Syh-Xiong <1850029304@qq.com>
Cc: netdev@vger.kernel.org, ap420073@gmail.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
References: <tencent_2F39F671005799059C7E934F21B79F927007@qq.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <tencent_2F39F671005799059C7E934F21B79F927007@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 2026/12/22 15:47, Syh-Xiong wrote:
> amt_err_lookup() validates amt under rcu_read_lock_bh(), but the drop
> path calls rcu_read_unlock_bh() before accessing
> amt->dev->stats.rx_dropped. After the unlock, a concurrent
> amt_dev_stop() can unregister the net_device and free amt,
> so the stats update can access freed memory.
>
> Move the stats update before rcu_read_unlock_bh(), matching amt_rcv().
>
> Fixes: cbc21dc1cfe9 ("amt: add data plane of amt interface")
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

I don't think this is necessary. amt_err_lookup() is only ever called 
from __udp4_lib_err_encap(), which already holds RCU and BH.

rcu_read_lock(); // ip_local_deliver_finish()
..ip_protocol_deliver_rcu()
....icmp_rcv()
......icmp_socket_deliver()
........udp_err()
..........__udp4_lib_err_encap()
............amt_err_lookup()
..............rcu_read_lock_bh();
..............amt = rcu_dereference_sk_user_data(sk);
..............rcu_read_unlock_bh();
..............amt->dev->stats.rx_dropped++;..// Still protected
rcu_read_unlock();

In other words, the RCU lock in amt_err_lookup() is redundant and can be 
removed.

Kind regards,

Qingfang

