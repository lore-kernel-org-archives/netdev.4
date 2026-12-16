Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418389;
	b=WgAd7NSkk6Kf6uuSelLJEVFv9YqvAwBhz9nAuoF8omYhZDPwXCpaFlTElDMTWgxaoBWi
	 TdVECWnpNHjfFCdnF/Tl7XQ4015l3DBbreaKQjxHhRbuPab2bGT9p0IU6shLBUSAVfmjW
	 cEOUmYZYe9MfExMxEcftcnwEKMrGv199j6UuZq7N2apy4XqRJdkVt6Jw0kqxmrwlcAtvw
	 wy1gXBfia4gfnGQFvWPs2U6u3/cyOngbbDJMkRDIrOIp8nJawyS0oeUSaKdrqu0tl1A1z
	 mCIA43fzUkznFg9IDOwLbMIFq8PUq35WRvk1iOsmnfBkH5BvhkHSygRL2zoecW/WXjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418389;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6hGmL6G+KATFt3cLhqFY3pOf7DaKm0LbuAF6sTMVMGc=;
	b=GhyJLRJGoAEMAgJOXwZvGATxQMKIpAEkVTFkjNXVyT9ERJvgLiliGfoWthh1qoap+Ofi
	 wzCd6KrY8ekA/HXybG+IDm8uvtQIHia7P2cIe04mW7BGDTOhHQX8DXm+x8SQojbi2fjJS
	 +Lpm88pWOlbxNibhvccYj2A4kSu6tO1g3oeESvxXJPNKlAhgW+JPVqi+EpTZ1EPeTv9Lg
	 w2S1LCGrP4S9XNYliKpo/FLyWMf9BfBPJArVHXuN8oY0GYultYIUsb7jS/j9hj7KwAmgr
	 ADdj6P4oZhTR9kzr4EuUCYybMfxyOjJ66R4q+PCL6oqtu/B06Rl/bKy2w+ASqqD9I7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P84475wc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A388606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P84475wc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750AE1F00936;
	Wed, 16 Dec 2026 10:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418389;
	bh=6hGmL6G+KATFt3cLhqFY3pOf7DaKm0LbuAF6sTMVMGc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P84475wcgOR0LxVI8Ruy0OPuHkhzyB6RiKWGf9OeiDEIkLuP+uhKms0PD8gsMwHH7
	 +uOmZ8CyBhN7eEJs+EQ5l0Ss2h0iluyjKZ7fc3DDCTLeAH7bivWxt62JNOx8E/IAgq
	 SSvDhyJWtxz76uMjea+LEUvmUlgikfzvPclIa3v6UguXkUgnaTakjracOELRx5DUNJ
	 mfs4Hvn+gVLJjMJA1tWmkW2W+2U/+ZAKIt6GwEuLhOpYV7qSS8Jgyoa7+pFpTkkqxk
	 oyn/LXOUkle6eNxrimztRY493ac9eXpx0aqm29boPCfG50xvbIX7d4yyRb62WEom0D
	 VKwKSNy+Fn0ZA==
Subject: Re: [PATCH net-next v2 2/8] net/sched: unbind class filters only
 after a successful delete
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, vladimir.oltean@nxp.com,
 fejes@inf.elte.hu, shawnq1@163.com, victor@mojatatu.com
Date: Wed, 16 Dec 2026 10:53:08 +0000
Message-ID: <179741838800.3136.546754685130672700@kernel.org>
In-Reply-To: <SER-FAOP.v2.r0.20261215052557-2@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557-2@mojatatu.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The permanent commit message contradicts the v2 code and
  leaves out a user-visible change.
- [Low] In net/sched/sch_api.c:tclass_del_notify(), 'return *deleted ?

--

net/sched: unbind class filters only after a successful delete

This patch changes __tc_ctl_tclass() so that tc_bind_tclass() runs the
reverse-binding walk only after the class has actually been deleted. To
report that, it adds a bool *deleted out-parameter to tclass_del_notify().
Once the delete succeeds, tclass_del_notify() now returns 0 even if the
notification send fails.

Link: https://lore.kernel.org/netdev/20261022144827.67604-1-shawnq1@163.com/

> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> index ed2679d351076..356c2bd56e0dd 100644
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c

[ ... ]

> @@ -2165,10 +2167,12 @@ static int tclass_del_notify(struct net *net,
>  		kfree_skb(skb);
>  		return err;
>  	}
> +	*deleted = true;
>  
>  	err = rtnetlink_maybe_send(skb, net, portid, RTNLGRP_TC,
>  				   n->nlmsg_flags & NLM_F_ECHO);
> -	return err;
> +	/* The delete is done; the notification is best-effort. */
> +	return *deleted ? 0 : err;

[Severity: Medium]
The commit message says:

  tclass_del_notify() can also fail while sending the notification after
  a successful delete, so its return value alone does not answer the
  question.

Does that still match the code? After cops->delete() succeeds, *deleted is
true, so this return always evaluates to 0. The error from
rtnetlink_maybe_send() is discarded.

Before this patch the requester saw that error.
rtnetlink_send()->nlmsg_notify() can return the nlmsg_unicast() error when
NLM_F_ECHO is set:

net/netlink/af_netlink.c:nlmsg_notify() {
    ...
	if (report) {
		int err2;

		err2 = nlmsg_unicast(sk, skb, portid);
		if (!err)
			err = err2;
	}
    ...
}

It can also return a multicast error when a NETLINK_BROADCAST_ERROR
listener overruns.

With this patch, if the echo or notification send fails, the RTM_DELTCLASS
request still gets a success ACK. No message is echoed and there is no
extack warning.

This change is visible to userspace, but it is only explained in the
v1 -> v2 note below the "---" line, which git am drops.

Could the commit message describe the new best-effort notification
behaviour, and drop the sentence about the return value? The patch has a
Fixes: tag, so stable would also pick up this error reporting change
together with the unbind fix.

>  }
>  
>  #ifdef CONFIG_NET_CLS
> @@ -2347,11 +2351,16 @@ static int __tc_ctl_tclass(struct sk_buff *skb, struct nlmsghdr *n,
>  			if (n->nlmsg_flags & NLM_F_EXCL)
>  				goto out;
>  			break;
> -		case RTM_DELTCLASS:
> -			err = tclass_del_notify(net, cops, skb, n, q, cl, extack);
> -			/* Unbind the class with flilters with 0 */
> -			tc_bind_tclass(q, portid, clid, 0);
> +		case RTM_DELTCLASS: {
> +			bool deleted;
> +
> +			err = tclass_del_notify(net, cops, skb, n, q, cl,
> +						extack, &deleted);
> +			/* Unbind the filters only once the class is gone */
> +			if (deleted)
> +				tc_bind_tclass(q, portid, clid, 0);

[Severity: Low]
This isn't a bug, but is the out-parameter still needed in v2?

In tclass_del_notify(), the "return *deleted ? 0 : err;" line runs only
right after "*deleted = true;". So it always returns 0, and the err from
rtnetlink_maybe_send() is never used.

Every early return in tclass_del_notify() leaves *deleted false and returns
a non-zero value. That makes deleted equivalent to a zero return value.

Could the bool *deleted parameter, the ternary and the braced case block
be replaced with something like this?

	err = tclass_del_notify(net, cops, skb, n, q, cl, extack);
	if (!err)
		tc_bind_tclass(q, portid, clid, 0);

>  			goto out;
> +		}
>  		case RTM_GETTCLASS:
>  			err = tclass_get_notify(net, skb, n, q, cl, extack);
>  			goto out;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557%40mojatatu.com
