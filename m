Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424471;
	b=g90Y09MWvcNDqB1k5ZVaU+n42a5Xb5S+IZemKquXi91wfTSHghHJJBA5kd/UMTUJuX+/
	 KU6nHg6sT5AmZ7v7J126VPnBIO5/YMeRv2rP0JKDW9AeYdmbAtyS/8XtRSFGkIkrahk1F
	 pyjmTCUiU6UD0gn8OkYsB1HP/qIHndVqmSBQeyYTie3w0EEyBHQ0WRKOCsJ9NiAg/lvW7
	 28+OJcHOlwArO9sZunyJru6rjWKCrHzey86caG6GVY5yQeeghFu7NJ0Y6AYpu7gE63ZAx
	 11ABF1h2H9PizqYKn0GwS85hfBmh4Wx49z7s2MWKg7M8HRnBcUpZjfpbcgvPl0H8Ywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424471;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dL291IG/+Psfr8zEtIBZ/fht2sFmHgZ4Ril5XHjXDRY=;
	b=WcPK/yvk13oYz+7/KnPykbPz7cVAXh1MrgAXSKFrMZDj3/COCCfgUraovs9zfqSru/Cc
	 gjyBW+39zJn8TzSEEiYh/LrG0Mn3DC/V+B7b7oZ40cxdiDifwCQ0tXqUPkECs80rHufbe
	 /oEzrMsGxyKcOLiqoOITnGiZZqJ6a9EEv/I4hCsByqgSTrY4s9NpdgtkzmeIQ2vp4nn2T
	 4kmmf4cXdfQeh3/sxB/ThB5jCE2PQ0x1V5QhUcZdmZE/kQAxuMqOTGLY7kLT/e5auirbn
	 l8Jpd99lQ3ZUSxQB3n1o1tN3d6lLxkLvMgInzYtuOjp9/USBEsw/NWD+0fEBAs74Zxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b="sNkFLbE/";
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=WsyrEdWS;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEB7606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEB7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=sNkFLbE/;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=WsyrEdWS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-13eddc7e57;
 t=1796424470; bh=dL291IG/+Psfr8zEtIBZ/fht2sFmHgZ4Ril5XHjXDRY=;
 b=sNkFLbE/lRn/2S+4Su6HNs+HD1cH+v8uKlWYhB6Gf6GFzKbK4oQPkAGCVEF6LCqTTl81ytJ7u
 VBuTT0NSrdTYiefqhbtxV4jZtkAKRORn8aw9ZGLBAwE4oSiIBmB0gNgcs31kLV2gxQYpTs4n2kA
 fEYu5ciYIt38XuJF9ThyixM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796424470; bh=dL291IG/+Psfr8zEtIBZ/fht2sFmHgZ4Ril5XHjXDRY=;
 b=WsyrEdWS7+ONn42ssqmHM9Y8yCwd7YwqYxyDu/ZT1N7QV4t8maEBSxym+Nhhvr0oAKS8IxXAn
 pKv3TeCuugrqGB4qICqJ8vmABSCD3yvmfeFboowjrA1CWyCuBbxGo6h/xs2p1d4xPFc28Z++DFC
 CixK3q20eCgwqVri+fhgnSs=
CFBL-Feedback-ID: 6b134313b6ab394d09800ef3:a32432fac6232fd1d27ee316b61fa53d
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b134313b6ab394d09800ef3
X-Forward-Email-Sender: rfc822; i.maximets@ovn.org, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <99874719-ad1d-4303-adac-274581b6ae78@ovn.org>
Date: Fri, 4 Dec 2026 23:47:43 +0100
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
Subject: Re: [PATCH net] net: openvswitch: read the ct timeout policy with
 rcu_access_pointer()
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Aaron Conole <aconole@redhat.com>,
 Eelco Chaudron <echaudro@redhat.com>, Ilya Maximets <i.maximets@ovn.org>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
 dev@openvswitch.org
References: <179607207065.562302.3053229720477342352@skku.edu>
Content-Language: en-US
From: Ilya Maximets <i.maximets@ovn.org>
Autocrypt: addr=i.maximets@ovn.org; keydata=
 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
In-Reply-To: <179607207065.562302.3053229720477342352@skku.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 5:37 PM, Kyuwon Cho wrote:
> ovs_ct_copy_action() keeps the timeout policy of the action's conntrack
> template only so that skb_nfct_cached() can compare it with the policy
> of a later connection; the pointer is never dereferenced through this
> copy. It is read with rcu_dereference() outside an RCU read-side
> critical section, so adding a ct action with a timeout policy makes
> lockdep complain:
> 
>   WARNING: suspicious RCU usage
>   net/openvswitch/conntrack.c:1435 suspicious rcu_dereference_check() usage!
>   Call Trace:
>    ovs_ct_copy_action (net/openvswitch/conntrack.c:1435)
>    __ovs_nla_copy_actions (net/openvswitch/flow_netlink.c:3478)
>    ovs_nla_copy_actions (net/openvswitch/flow_netlink.c:3617)
>    ovs_flow_cmd_new (net/openvswitch/datapath.c:1058)
>    genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
> 
> Read it with rcu_access_pointer().
> 
> Fixes: 7177895154e6 ("openvswitch: Fix conntrack cache with timeout")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype. It reproduces with
> CONFIG_PROVE_RCU as any user in its own user and network namespace: a
> conntrack timeout policy created through nfnetlink_cttimeout, an OVS
> datapath, and a flow whose ct action names that policy. With the patch
> lockdep stays quiet.
> 
> Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN);
> the patch is against net (76fca30e8d34).
> 
>  net/openvswitch/conntrack.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

This doesn't cause any real issues, so may as well go through net-next.

> 
> diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
> index d3326edcabf7..fc0779e30be2 100644
> --- a/net/openvswitch/conntrack.c
> +++ b/net/openvswitch/conntrack.c
> @@ -1432,7 +1432,7 @@ int ovs_ct_copy_action(struct net *net, const struct nlattr *attr,
>  				  "Failed to associated timeout policy '%s'",
>  				  ct_info.timeout);
>  		else
> -			ct_info.nf_ct_timeout = rcu_dereference(
> +			ct_info.nf_ct_timeout = rcu_access_pointer(
>  				nf_ct_timeout_find(ct_info.ct)->timeout);
If we're changing this, we should also probbaly change the other place
in skb_nfct_cached().  It is inside the RCU read section, but it's better
to be consistent.  I'd suggest to also add a comment to the nf_ct_timeout
in the structure that this pointer should not be dereferenced.  It's a bit
of a dangerous thing to store it in there, especially without a comment.

Best regards, Ilya Maximets.
