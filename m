Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325345;
	b=EnSeHxA6i5kg3uArb8ynnV5/sm1iUWXBBh2GuSj0fo/1oq8cZsvH9pLOWL4M8HGn26dW
	 vwJoTFt4HYCB0s6rAaOvVTGX6xa2qJsxFOOf2iJWSa9Cr+slBE1a1B/7y1Q7yOe/dqHvv
	 CYeA1zuhxRqZR38dCg03HzTroeTF+uvW8hMMZlOjnFh77VfdVqkcVT7f9++8k1dSm5y/I
	 F1MmYoTEsGtx2Aw9/XCBzSf7XrhguNdq3acmWW28x0qhYvj/k86CKje02rCHkS0LAFEOy
	 lfp3j0D5ZbassCpbDLV47LtZTEjcTqGvLZuYAdEqJ8xyXKfAbDLwXY1SHTFkR5dbsXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325345;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:Subject:CC:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=t4dJrudZUiTwgIFertJITQbn2tVszHvvTlSCjwlnbpA=;
	b=3cCb1e84JbVZCxiJDBNFgkM0mTHVvWvuo3ICLbOQ+k6YGA/9S2kVNGgLWizD2JBmDwe2
	 uzEeyFvjOxWhF0wTPQnn8D2h1Gp/5O9u024Du3+Tk9Rv4xdRPIT1ooaoSdu8//aI3Gy97
	 CCVBQkCnYbS2i02oLFnJZa8LqjGY9luOmgkfZ7W58f9v70tnvkmqlRJSgiaiZBcyCdrGa
	 VDy5NGGU4iL5OFnV1pVLe3/fx6+e4l3XJi7pFUI/QMnpOdHMDXfjy8+W3lGM9puf4rW0U
	 LNXfbvj/n2XY50aOVO46okVLintpWqWF41qbrcgLoz9oUNL94soAkExEAmnxWjl2Ahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Ca555Hb+;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E680606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E680606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Ca555Hb+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325345; x=1828861345;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=ZGi2n0X0S6nTBFKEAvBYkzOY01u/jbC+68XZOE4xgwM=;
  b=Ca555Hb+coxNVw7koIMgeXxoS7azFqnWfvtBN4CX+Rc4fr8NwBVmS+UZ
   8z7DZIgkbe9Ohbp6akiUlClDhtpe78/AuRslevpqCYTxi1AL3nl9EE1uF
   ZJoPL2quJLXpkaslMWyJ/aUyYXoSO1uWyYwJe+HknhNkVnWgLkAwoNVgW
   iDdUZd/0clhHGeWQFBMoesYVQkQsziexp+Pbm3jDnDBUXW/nxZx66SUPL
   5gKWqFMKl+/oheNlj77qWv9mbf6lwPiUAvpGF6+znBNYuJ+VaQNXInaVu
   plwSYqGb1ZW7mbSJ5lDSvgMeH72S+N8BZPJ9ep3+/630S/kJXXXQAW7Tn
   g==;
X-CSE-ConnectionGUID: E31sIRsNSy2yavQyXVC/Cw==
X-CSE-MsgGUID: CB2kPg41SNO3IJ9pZuc7sQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="78939532"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:02:22 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 15 Dec 2026 02:02:22 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:02:21 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 15 Dec 2026 10:02:20 +0100
Message-ID: <DNL6NQR4OU3B.2CK80AI7636EE@microchip.com>
Subject: Re: [PATCH net-next v2 01/10] net: microchip: vcap: fix rule move
 for rules of coprime size
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horatiu.vultur@microchip.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261210-sparx5-l3-fib-tracking-v2-1-a267d9b3606a@microchip.com> <179727177065.3136.8159723141065088924@kernel.org>
In-Reply-To: <179727177065.3136.8159723141065088924@kernel.org>

On Mon Dec 14, 2026 at 7:09 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] Rule moves in vcap_fill_rule_gap() and vcap_insert_rule()
>   (drivers/net/ethernet/microchip/vcap/vcap_api.c) no longer clear the=E2=
=80=A6
> - [Low] The patch changes how vcap_insert_rule() places a rule inserted
>   before the first rule.
>
> --
>
> net: microchip: vcap: fix rule move for rules of coprime size
>
> This commit changes vcap_insert_rule() and vcap_fill_rule_gap() to move
> all rules below the insertion or deletion point as one block. The offset
> is a multiple of the LCM of the rule sizes in the block. On delete, only
> the removed rule's own addresses are initialized before the move, the
> post-move init in vcap_del_rule() is dropped, and the kunit tests are
> updated to the new addresses.
>
>> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/ne=
t/ethernet/microchip/vcap/vcap_api.c
>> index 0f8d98f2094d0..4fed72509422a 100644
>> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
>> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
>
> [ ... ]
>
>> @@ -2501,59 +2558,51 @@ int vcap_mod_rule(struct vcap_rule *rule)
>
> [ ... ]
>
>>  /* Rules needs to be moved to fill the gap of the deleted rule */
>>  static int vcap_fill_rule_gap(struct vcap_rule_internal *ri)
>>  {
>
> [ ... ]
>
>> +	block_lcm =3D vcap_find_move_block_lcm(admin, ri);
>> +	vcap_move_from_block(addr, block_first, block_last, block_lcm, &move);
>> =20
>> -	/* Update the address in the remaining rules in the list */
>> -	elem =3D ri;
>> -	list_for_each_entry_continue(elem, &admin->rules, list)
>> -		vcap_adjust_rule_addr(elem, ri->size + gap + offset);
>> +	/* Apply move to SW representation */
>> +	vcap_move_rules_sw(admin, ri, &move);
>> =20
>> -	/* Update the move info */
>> -	move.addr =3D admin->last_used_addr;
>> -	move.count =3D ri->addr - admin->last_used_addr - gap;
>> -	move.offset =3D -(ri->size + gap + offset);
>> +	/* Initialize space used by ri, as it may not be overwritten by move *=
/
>> +	ri->vctrl->ops->init(ndev, admin, ri->addr, ri->size);
>> =20
>> -	/* Do the actual move operation */
>> +	/* Apply move to HW. Move operations disable the rules they move, as
>> +	 * VCAP_UPDATE_CTRL documents, so the vacated positions need no init.
>> +	 */
>>  	vcap_move_rules(ri, &move);
>
> [Severity: Medium]
> Can this leave stale copies of moved rules in the VCAP?

False positive, same as on v1.

No. The VCAP_UPDATE_CTRL description, the same on sparx5, lan969x and
lan966x, says:

  "Move operations automatically disable rules when moved; so it is OK
   when source and destination ranges overlap."

The moved rules are left disabled at their source addresses, which is
why a move into an overlapping range is safe.

It is confirmed, and tested, for all clients. The old init was simply
unnecessary, the hardware does it.


[...]
