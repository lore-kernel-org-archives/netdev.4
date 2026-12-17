Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500645;
	b=MjucCW9mTob3CgJfbVzKUe+jIFtvSBtVSGx+g/jeHxVkv3C3JKM83N+L8VpIfm8AWz3C
	 o85aWjLklmXwK97AX0t8A1YuHJ34Q8SlEnbUuh9jTwDptE3RB00+oz9v0HcqFGlmJIYbc
	 0JxQQqo86OF+b9NPKj1cipE0yok/V4Eioggo419sK+pKu7Qc9EgFD9bxFXkg2EYKpoCtz
	 OqSnI+coWdlCp+sCbniFR375JGQ3bvZAjZeJwa+ugeaE4wKhoHwKgA8P1TZCY3S3bnyXF
	 HIH4b1o/duIRNGjA6ebfwgU1TvOvKRevaRyNvrrGZn+RadgXCFFCac3iOupwHoeNbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500645;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:Subject:CC:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=1a64UnXmGO1jXBXdveJ1p5iRAYNJ6AwXq4gFWtWoSpc=;
	b=5r/BhG+LQy6J4P9RZb7nLuHqRD1PkB5LR5os5B8OttagCwXARzHGYwQRdvyzeR5Lf1ae
	 01HkE5K5d9UFySA6WVEBKokTyYBqaCiSdiitEDtKgXXIgQ197dqjIeVp4dG2a4NVWcpXj
	 768fZPYA6r7FS4ZBOCB2OtHuWuqnuRLq3ujCDiaemPTITkoK+X2iA4TyrG6ITScgWo+1f
	 ZZQPnW/1MeuzxZpeqWWe6iUEPpt0/F63BIIVN6qOCmgTXhjA3UFqMFcy0SIdpYOkctBTj
	 j37ePC5xl3GGftb6ux6vGiMu4nmfOnbZa9nImtey7HroqmSShcjy6aHvQBsZ6O4Cx8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=1ji8fAoK;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F82B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F82B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=1ji8fAoK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797500644; x=1829036644;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=DjhlXcLy6LfSBg4nLN/+oqSmwyy2NEMZz7tzqLxI278=;
  b=1ji8fAoKTw7Ljk2piRs/I/gnZ5bYdBxd/VoTeeEcSmB9RDzVQ91K5N3u
   hOmG4MuCa4F41iLTeDodwTIZ1OosSqOdA1YlB/oW2pDx8arQ98MdoHnIs
   +z0s3KaagKzi/pa8+UhfETJ3I8wukrFxR7c1gX5FmI6IQPslsWEIC6/oe
   6muyo7VchgRWMhChNRuLAUOg/rOr+aVoJe6qXp91omxZ4QpDrUGu9xAUX
   nbxz2mEEPFuACQZurc0PRWwBBctxDj3JH+t2Zz6lFPNM/Q2wtWugDrGIV
   bYtJy8JxdQfrj/gje0+PymFFmydwVxw/PMnHqZJdVwl3yLJ4bRUDAkjvb
   A==;
X-CSE-ConnectionGUID: h+215SmcSzG5xwYAyezX/g==
X-CSE-MsgGUID: cgOe5m4MRNuE+jYd/wRyKg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="299454480"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 17 Dec 2026 02:43:58 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 17 Dec 2026 02:43:57 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 17 Dec 2026 02:43:57 -0700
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
Date: Thu, 17 Dec 2026 10:43:56 +0100
Message-ID: <DNMWSOI1PRTO.CBWDIT45RTM5@microchip.com>
Subject: Re: [PATCH net-next v3 01/10] net: microchip: vcap: fix rule move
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
References: <20261215-sparx5-l3-fib-tracking-v3-1-5f6325333bea@microchip.com> <179741539588.3136.15469012997551698835@kernel.org>
In-Reply-To: <179741539588.3136.15469012997551698835@kernel.org>

On Wed Dec 16, 2026 at 11:03 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1 (1)
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In drivers/net/ethernet/microchip/vcap/vcap_api.c,
>   vcap_fill_rule_gap() / vcap_del_rule() no longer clear, in software,=E2=
=80=A6
> - [Low] In drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c, the
>   patch seeds vcap_api_rule_insert_reverse_order_test with a fixed X12=E2=
=80=A6
>
> Pre-existing issues:
> - [Low] Inconsistent value of last_used_addr for an empty VCAP.
>
> --
>
> net: microchip: vcap: fix rule move for rules of coprime size
>
> This commit reworks vcap_insert_rule() and vcap_fill_rule_gap() so that
> all rules below an insertion or deletion point move as one block. The
> offset is a multiple of the LCM of the rule sizes in that block. On
> delete, the removed rule's addresses are now initialized before the move,
> instead of clearing the vacated range afterwards. Inserts also get
> -ENOSPC checks under the vcap lock.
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
> Can the hardware move leave stale copies of the moved rules, still valid,
> at the vacated source addresses?
>
> Before this patch, vcap_del_rule() called ops->init() on the bottom of th=
e
> old block after the move:
>
> 	vctrl->ops->init(ndev, admin, admin->last_used_addr, ri->size + gap);
>
> The new init covers only the deleted rule's own range, and the move
> usually overwrites that range right afterwards.
>
> In vcap_api_rule_remove_in_middle_test, deleting the X6 at 774 now inits
> 774..779. The X3/X2 block at 768..773 is then moved up by 6 into 774..779=
,
> and 768..773 is never cleared.
>
> Correctness now depends on the move clearing its source. Looking at
> sparx5_vcap_move() and lan966x_vcap_move(), they only program MV_CFG and
> UPDATE_CTRL, with the entry, action and counter disable bits left at 0:
>
> 	lan_wr(VCAP_UPDATE_CTRL_UPDATE_CMD_SET(cmd) |
> 	       VCAP_UPDATE_CTRL_UPDATE_ENTRY_DIS_SET(0) |
> 	       VCAP_UPDATE_CTRL_UPDATE_ACTION_DIS_SET(0) |
> 	       VCAP_UPDATE_CTRL_UPDATE_CNT_DIS_SET(0) |
> 	...
>
> The register headers in the tree also don't describe the move semantics.
>
> The insert path relies on the same assumption in two places. One is when
> vcap_move_from_block() returns a negative offset and the block moves up
> into a gap. The other is the padding left by roundup().
>
> move.offset is a multiple of the block LCM. So any source entries left
> behind would be complete, aligned copies of the lowest rules, sitting
> below admin->last_used_addr. They would keep matching traffic after
> software has deleted the rule, until a later append overwrites them.
>
> Is the VCAP_UPDATE_CTRL behaviour confirmed for every instance that uses
> this code? That would be sparx5 IS0/IS2/ES0/ES2, lan966x IS1/IS2/ES0 and
> the upcoming LPM. If not, would it be safer to keep initializing the
> vacated range after the move?


False positive, same as on v1 and v2.

The VCAP_UPDATE_CTRL description, the same on sparx5, lan969x and
lan966x, says:

  "Move operations automatically disable rules when moved; so it is OK
   when source and destination ranges overlap."

The moved rules are left disabled at their source addresses, which is
why a move into an overlapping range is safe.

It is confirmed, and tested, for all clients. The old init was simply
unnecessary, the hardware does it.

[...]
