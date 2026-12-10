Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873320;
	b=408L+KcSagiRvR8vgo0nBq5fqkK5qX2MsIroh25p3L40mgGdfvLoFKLrb6Z5DOCzlfmZ
	 16S0OJEpdKoNHkKGc8e9T0xgYabNPq24Yqk5SX2yuWQhSxdk3pXn/JlfSyDHgnFzoU5fJ
	 EcFdUHRcCxbp0u/e50O4J8PBXoT6EAAPJ2Wugx7KFua0YMXGmx38MXzZaq6xgSni/Rqrl
	 sOJSORaFKOg+iZ/Ejs2vqWauxW+ykleDfuTsRe6MmiNcMlpA1s51hFHmAu0bB9OPwS0CZ
	 lB0/5jWiBxp2RcpqL7UtIcqHCDVFmWJoaeyoUhHR/vAhN9zuEA9TYUxkz6p6IoN6Qtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873320;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vLoH3L8ZybzAZ+g42Hve9BqExy7kL1chUn4B7KkVKHw=;
	b=AGULUKeAL14bGmvvIA0v6sEddBOsT40oGnNd6Wbvch+qrHsWv3Y0HYFO59ii/41NAZsl
	 OwJPtA5MAQ1ybyZ3FZr+3ZhlAFYpR14D8vdwhxp9bandoNiYxjHkIkRNncjofnlFE/wS8
	 6QHvs6t7KDXVbLsb/7xZobCK6dzlvf4Hl0EA+qRhLJNHKQoO0ze+vbhMlWE2OkI+4j+jX
	 271an2PdZZLkgY6is6bFzP/9CayWpdl8oq8WsEmyFdrOmu8cq2l226gYQNo5dqSi1O229
	 2Fre81sC4Rr+SeF/yMTaTPGHXqQYGoy5BpFTVuaXNxFnEgie0cK/qM+e4k8MvME/I4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z47LqInX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE35A606A338
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z47LqInX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4331F0092B;
	Thu, 10 Dec 2026 03:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873320;
	bh=vLoH3L8ZybzAZ+g42Hve9BqExy7kL1chUn4B7KkVKHw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z47LqInXBQj7dxoZ2v60dJxpEcsKIuBeHLidEebnEsZZJCrk85mYh8OXlhKpKcHqH
	 yWh3DdRJRuTGOx2YUNZ8dRXYxdQuAn0/sHmv641Gst7XUpfvx0VRzPBucY86/eslO/
	 QFeGZksWXFuFej8wmLimrHE8HiPunW8UhkruWwy/jngaWT57a3CtbuyiVNCP5WAT/q
	 HS8w+cNV5nzyyY7SwLCpF2ZNnFfKKTrT2lOy4opm+DwC0vB4bR2FaY727zY6nh/+pU
	 QRZSxNwy9h0Y+p88qPWhtoyUnjepqOXRR4RMyiN/QHPX6TSHikpzGNxTyCUAus3+Kl
	 u0S7t0jHRpIkQ==
Subject: Re: [PATCH net-next 4/9] net: microchip: vcap: make vcap actionset
 decoding type_id aware
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 03:28:39 +0000
Message-ID: <179687331935.3148.12027237601657946299@kernel.org>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-4-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-4-bb83dbbff918@microchip.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Since this patch, reading a rule back depends on the TYPE action
  field being present in the encoded action stream.

--

net: microchip: vcap: make vcap actionset decoding type_id aware

This commit changes vcap_verify_actionstream_actionset() so that it
decodes the TYPE action field from the action stream and compares it
with the actionset type_id. Before, it only matched on subword length.
This is needed for LPM, where the ARP_PTR and ARP_ENTRY actionsets
share a subword length and differ only by type_id.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
> index 6563bd7187ab5..7d512291df8cc 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c

[ ... ]

> @@ -1365,8 +1366,12 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
>  	if (!fields)
>  		return false;
>  
> -	/* Later this will be expanded with a check of the type id */
> -	return true;
> +	typefld = &fields[VCAP_AF_TYPE];
> +	vcap_iter_init(&iter, vctrl->vcaps[vt].act_width, tgt,
> +		       typefld->offset);
> +	vcap_decode_field(actionstream, &iter, typefld->width, &value);
> +
> +	return value == info->type_id;
>  }

[Severity: Low]
The commit message says:

  Encoding always writes the TYPE field of an actionset, in
  vcap_add_type_actionfield(), so a rule read back carries the type_id it
  was written with.

Does the code actually guarantee this? vcap_val_rule() ignores the return
value of vcap_add_type_actionfield():

drivers/net/ethernet/microchip/vcap/vcap_api.c:vcap_val_rule() {
    ...
	vcap_add_type_keyfield(rule);
	vcap_add_type_actionfield(rule);
	/* Add default fields to this rule */
	ri->vctrl->ops->add_default_fields(ri->ndev, ri->admin, rule);
    ...
	return vcap_rule_space(ri->admin, ri->size);
}

vcap_add_type_actionfield() calls vcap_rule_add_action_u32() or
vcap_rule_add_action_bit(). Both end in vcap_rule_add_action(), which
returns -ENOMEM if kzalloc_obj() fails. In that case the TYPE action is
never added. vcap_val_rule() still returns success, and the rule gets
encoded with the TYPE bits left at 0.

With the strict comparison above, could such a rule fail to read back?
Take a sparx5/lan969x IS0 CLASSIFICATION or CLASS_REDUCED rule (type_id
1). No actionset would match in vcap_find_actionstream_actionset(), so
vcap_decode_actionset() would print "could not find valid actionset" and
return -EINVAL.

That would make vcap_get_rule() and the debugfs dump fail. It would also
affect vcap_disable_rule():

	err = vcap_decode_actionset(ri);
	if (err)
		return err;

	ri->state = VCAP_RS_DISABLED;
	ri->vctrl->ops->init(ri->ndev, ri->admin, ri->addr, ri->size);

Here the rule would never be marked disabled or erased. Also,
vcap_disable_rules() stops iterating on the error, so the rule would stay
active in hardware.

Before this patch the check always returned true, so these rules still
decoded. The ignored return value already existed, but this patch now
depends on it.

This needs a small GFP_KERNEL allocation to fail, for example under fault
injection. Should vcap_val_rule() return the vcap_add_type_actionfield()
error instead? Otherwise, the claim in the commit message could be
weakened.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918%40microchip.com
