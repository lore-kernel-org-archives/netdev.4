Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415398;
	b=3rHkaCtRXrZx6YwwLfR7HCOXJ/FvY91Af+JPB+318QZeO20IoVrPfPOETRpLsP8iDHpt
	 JOITBwsn2fsT7beOBoemLG25qQJcsfSZKdpKE7FhmFeVNogNestj+pj2uYpzjJYw45DMq
	 sbnT9jtAmWZJASbUM+aM0HLJ4VzUATKrpKhKl97W8ppZdrz57xOXEsLIqw6J8pk10c+CU
	 CiQ7345L9oGlVtNuw6xnsraP/TY1DZId9pGkTZYXZxXGPXh8euOgKbDFkXPtuJfvB7uSS
	 ZsrU0o6Q+dn+LyYmp8LmcBF9PT/pcpU7BzFiTk5Y/EtZPfRNpV61mgGrGYDBU5Tj6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415398;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=grjnw5puPE7l6wtsnF5LhOYtUkCM8JT1M9xJZAAwKu8=;
	b=jw4TkvFRAJW5X1sJ3sdP3V+Cqs1DfFZpuWO+dLMlovziovT6liFUpKNt1+BtCh2+yg+N
	 7NyYJh9D7uCcyiOz3UM64e6sFfwHUo5HLmGyDMAQ9g+ex9I3oGZKMgdnek+ndesQxx2vu
	 aC947NmdXfL57exZarsogUXGEHsKcqX6pOvr+89jesO9/j3h6CYlwhMppEvWfN44pniFA
	 BcfGe27oiNrUZgVr5KjZSG/l2Julm4O1+5Gu32sZNHrEVsRZJkKBYW3Q9VQm+m0RFC8Xp
	 qDGX8s87zwsc5AoBorlufDgKieHyhLYCLdU/5IOKa4Zdq4s4U7IuWF13hyGsWpCEp5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FD/pJvVW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EB9606A336
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD/pJvVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5F531F00936;
	Wed, 16 Dec 2026 10:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415398;
	bh=grjnw5puPE7l6wtsnF5LhOYtUkCM8JT1M9xJZAAwKu8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FD/pJvVWL8KCxeuhDRqRc6aaW8vZf0KCOAQjMChex5pgb2rV6HqOAjSwBNqMsXmse
	 X2xkSSQtPz7eUoRViBuWZ6fn5E8r1tWUNzFydsxkkDRykxGdYWSVTiLih4wnp90ixo
	 exhdyT5z/52OZ5e3Xg+e3eRsCPcWikRzTsD/Ch/fRszvtYh97AV2E7TTdmSxwpzqTr
	 76ftNqzK/S8KegZJlWpVIt+7mON+fHKeSeylwMxRZ23F8O55DrQCkwY9N2NqQv19Hq
	 cOqU0xjtWYAyctVQJ9oQ7QxrHsmuy0Ld2safL+uFPjuzzlT6awSIFepp+LH0A/0I/P
	 exdXatZw9cWvA==
Subject: Re: [PATCH net-next v3 05/10] net: microchip: vcap: make vcap
 actionset decoding type_id aware
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:17 +0000
Message-ID: <179741539735.3136.8460345782309087330@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-5-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-5-5f6325333bea@microchip.com>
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

- [Low] The patch adds a type_id check to
  vcap_verify_actionstream_actionset() in…

--

net: microchip: vcap: make vcap actionset decoding type_id aware

This commit adds a type_id check to vcap_verify_actionstream_actionset(),
so that reading a rule back can tell apart actionsets that have the same
subword length but different type_id values. The TYPE field is decoded
from the action stream at the offset from the actionset model and compared
with the type_id of the actionset.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
> index 0df468d1223b5..a72d787ae3c88 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c

[ ... ]

> @@ -1358,8 +1359,12 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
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
This isn't a bug, but does any KUnit test reach this new decode and
compare code?

As far as I can see, every KUnit path that reads a rule back uses an
actionset with type_id -1. Those calls return early here, before the new
code runs:

	/* a type_id of value -1 means that there is no type field */
	if (info->type_id == (u8)-1)
		return true;

The paths I found:

  vcap_api_rule_id_test() in vcap_api_kunit.c is the only caller of
  vcap_get_rule(). It creates its rule with test_vcap_xn_rule_creator()
  using size 12. That maps to VCAP_AFS_FULL, and FULL has
  .type_id = -1 in vcap_model_kunit.c.

  vcap_api_show_admin_test() in vcap_api_debugfs_kunit.c goes through
  vcap_show_admin()->vcap_decode_rule() on an IS2 VCAP_AFS_BASE_TYPE
  rule. BASE_TYPE also has type_id -1.

  vcap_enable_lookups(..., false) in vcap_api_kunit.c ends up in
  vcap_disable_rule()->vcap_decode_actionset(), also on an IS2 BASE_TYPE
  rule.

The KUnit IS0 model already defines VCAP_AFS_CLASSIFICATION (type_id 1,
2 subwords) and VCAP_AFS_CLASS_REDUCED (type_id 1, 1 subword).
test_vcap_xn_rule_creator() already writes rules with them for sizes 2,
3 and 6, but no test reads those rules back.

That means a wrong offset, a wrong width or a bad comparison here would
still pass every KUnit test. The commit message says the check also
applies to IS0 CLASSIFICATION and CLASS_REDUCED on sparx5 and lan969x,
and to IS1 S1 on lan966x. A regression in those actionsets would only
show up on real hardware.

None of the later patches in the series seem to touch
vcap_api_kunit.c, vcap_api_debugfs_kunit.c or vcap_model_kunit.c.

Could a test be added that reads back a CLASS_REDUCED or CLASSIFICATION
rule with vcap_get_rule()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com
