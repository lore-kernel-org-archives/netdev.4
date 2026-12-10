Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905068;
	b=A5bgCdPjFZrdarSm540QeeP0IQ7aba16ZevzCLdhpGimyfovaTE3X0xhOYJ77+7Oyujg
	 c4vyafxCrKbnHqja+ucyACltf345Sc8CzZPf5NG8oLS04xiTEf62k6WUkX4ZYIupNYFYZ
	 wrh7QDHC/e+f+5e/AtTSOOzh6bl5ECNszoMzMbnguNnSKj0vNfMjIig7V8y3R1gyWODZf
	 oTF+HzOXKNUOiYj9qQt5AV27Xk0d61UwcPg9aawf61TlBaw+AGDfZnv0zL27HBs0atsk8
	 IA2L6NeI5Pra3oPEeJd5XIcKVM1n4RXMnHHrFWGtm4g31I/ouKudOfgGe2BLDBWi+MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905068;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:Subject:CC:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=RCO7avjff7FX/FGNq3U+paPvwHEldKG2Gx+daI0ksIE=;
	b=k+AX1e9sdeP6cCk28tihS6BT+2G3IbdxlY2CrX3BTjQW8eu6dmYcb/w3iqhWp//an9R0
	 kaWpR/eYLfOFwQ3NvJcDHQNcOBBPPL+In7dMB3KmjrrxFGgjBQwTs4w6N1Un4tQHseGH0
	 4Sl5fG2/UP8Eocj714kr+GmZHS2g+soZPWpyLbad8mohl0xobz5R7v1omRIV32YG5Jwaw
	 dMDmmI/P7o8RpLQ9Os/gT1tfhdy6BSGU1TJFaPz0Ef30xJ4N6KD9QGatWhB5YyErwFVit
	 oQ75nWHG7gL1P1JbSW3MqkzCoUU4DBnGz59MWgXxOIFJRcU33S7XfMEqckTIy7E49Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="w3nZVEe/";
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C01B606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C01B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=w3nZVEe/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796905076; x=1828441076;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=+b9PpTy+TRsEY+lgoid/IoCPIiadjm8B1p1FgNaooBo=;
  b=w3nZVEe/lIHn88nepNvPinunzxAiXp+gPgdYS1VvCF2/zWwQLGh7405P
   +rzio4grjaqT4Ym86XUCEQE7GFZIkc/6SjNr3npakcN8B/puE1Ie1zn0g
   YQIiiGGkkz5cnwk2WbxiCeAHVAPQJIFyg8imr1YZ4msYcoMJg6V434y92
   9auHeTsJTge/EdUKCXxLu/ZRr/A4xv6i3GwnwnopopXIj1Mu87FVGLM8R
   H96OS+HyYubxysgekuXUWbmHJI2qABaIaogCOvXLQ5M6TcYQL4r2aGDUh
   krK/soSspWT8yK/ZL9s0tRZA+3eGJBgNmiW1vS9eVEhNKb7xp5oDBjr9M
   g==;
X-CSE-ConnectionGUID: 0oOBYvU5QDulTDNIwxJd3g==
X-CSE-MsgGUID: dOx7oPxVTaiD9WIjssX4bQ==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="67728461"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 05:17:55 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 05:17:46 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 05:17:45 -0700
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
Date: Thu, 10 Dec 2026 13:17:44 +0100
Message-ID: <DNH1OMORGL5Y.2C12MY5620WJE@microchip.com>
Subject: Re: [PATCH net-next 1/9] net: microchip: vcap: fix rule move for
 rules of coprime size
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261207-sparx5-l3-fib-tracking-v1-1-bb83dbbff918@microchip.com> <179687331790.3148.8022734801643793277@kernel.org>
In-Reply-To: <179687331790.3148.8022734801643793277@kernel.org>

On Thu Dec 10, 2026 at 4:28 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] After this patch, the shared VCAP API relies on the hardware
>   MOVE command (VCAP_UPDATE_CTRL UPDATE_CMD MOVE_UP/MOVE_DOWN) to=E2=80=
=A6
> - [Low] vcap_insert_rule() gains behaviour changes that the commit
>   message does not describe.
> - [Low] No kunit test reaches the new front-insert branch of
>   vcap_insert_rule() any more: `addr =3D admin->last_valid_addr + 1` at=
=E2=80=A6
>
> --
>
> net: microchip: vcap: fix rule move for rules of coprime size
>
> This commit changes VCAP rule insertion and deletion so that all rules
> below the insertion or deletion point move as one block. The block moves
> by an offset that is a multiple of the LCM of the rule sizes in it.
>
> On delete, only the addresses of the removed rule are initialized, before
> the move. The patch relies on the hardware move to disable the source
> rules. The kunit tests are updated to the new offsets and addresses.
>

[...]

>> -	/* Do the actual move operation */
>> +	/* Apply move to HW. Move operations disable the rules they move, as
>> +	 * VCAP_UPDATE_CTRL documents, so the vacated positions need no init.
>> +	 */
>>  	vcap_move_rules(ri, &move);
>
> [Severity: Medium]
> Is it safe for the shared VCAP API to rely on the hardware move to
> invalidate every source address it vacates?

Yes. The old code was unnecessary. The VCAP_UPDATE_CTRL register
description is the same on sparx5, lan969x and lan966x:

  "Move operations automatically disable rules when moved; so it is OK
   when source and destination ranges overlap."

A source address that the move does not overwrite is left disabled by
the move itself, so no stale copy stays active. This holds for every
current client, lan966x included. In your insert example, addresses
22-23 are source addresses of the move and are disabled by it.


