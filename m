Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253406;
	b=ivLsAmf3Bnpzun++G0SqsyaalZbH2oZXWOYH4DAmcxHGxPogDY5y5nDDP4r9rKXXzjea
	 pSQwkiewuPr4g0748womwFw7tMLV6lv/1hQ6wshLzMK8g2wCJv48Zm7JJpC2MP5y5nlwF
	 McFbSB1Eja28I0K2NK4CMiejnyOcSB/vWn5Z4VDjvSR0N4+X/AZ69c3crF0EDSmsiOulJ
	 dWYvR9cpa+EjstwVriMzWGos2hA8RitA/vrEisPk+JiKMQeGP4W3fADmDwjwDUj4mhqPc
	 gwe5p/YVPdLawNVcWmdxV1dmQ9S1neV2Mp9M3kKU+SRsh0X6r9n2fUk4HkqbPGtNb1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:CC:From:To:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=7mxPhhWoAKod0eXnj9UCMiv0M8JnGJ+JOujR2PyYaco=;
	b=S1981a8ugUJghTLjINfPYXje1D04zLkC4VtdhY/vCgdK3tfmwfSixBSxRg6KzsjZNNi0
	 b8kiD6+rsPBMdwGfhY5BCaxi7Ywl3WiipFUfjTNHIoV/SACg2J86PD0Ne9gwXbdfhOSDZ
	 bMZ6jVJCXknFZgjR7odhPtTWcjop8I6iTddwGhBfERKEhiVvoW9gz/PMIGF8CFxlKZSFR
	 1EuV1CLaBJD8myo4n7HB6prSAtFTJ2J/Ssnl03eYQACI1RblG2OlqVH+h+zR7qCYA/zJ9
	 ZjgtpXUmHwQTEOoxfJUC1kaD+L5kfpXobwiQg0liTHf81ekkdU3wThyiJMkeKS+a9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=MRWKHvY7;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDA6606A32E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDA6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=MRWKHvY7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797253406; x=1828789406;
  h=mime-version:content-transfer-encoding:date:message-id:
   cc:from:to:subject:references:in-reply-to;
  bh=3+e61I/9Kdvo23NG5S0bZILw6qft4I2JFjcP+is2ccQ=;
  b=MRWKHvY7cd1pebqsGVsfnufhxJnC07ZLoGfh2+DciUrkfwvKvK6Ghfi9
   OzofJ1Vu95tY+DbFtW4NHmztK9y+bkSNWEsII98gi/c+nVv3oLCCKmQ+s
   XMseQkm+ttCyIvv5rXR07hY/DH1tyqt3dJ5DFxT4P6swQgt/TgbRWF3gv
   u0VACqc45AtudCro5fa7cqt5unHXFgTc3PYFPBChoCttoIsPyrGqUEy+U
   1bVFgIpZjF9VnccMchp90jmYIVG8udlY8wWo4O5EgxhW6n76MW6QqbxCJ
   byRzy2HalFVqP8L8H9L6GO4e9J+tcZ70BoAh+oaBqym7nOy6rjm8GP9r3
   A==;
X-CSE-ConnectionGUID: JKeKF8y3SLWUX+qU8c666g==
X-CSE-MsgGUID: kjGI46TgTQCNzLbdns99ow==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="78873278"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 06:03:19 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 14 Dec 2026 06:03:18 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 14 Dec 2026 06:03:18 -0700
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
Date: Mon, 14 Dec 2026 14:03:17 +0100
Message-ID: <DNKH5OI56JDW.DK124I73VOBG@microchip.com>
CC: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>, <linux-arm-kernel@lists.infradead.org>,
	<netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Subject: Re: [PATCH net-next v2 03/10] net: microchip: vcap: index rule ids
 with an xarray
X-Mailer: aerc 0.21.0
References: <20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a@microchip.com> <20261210-sparx5-l3-fib-tracking-v2-3-a267d9b3606a@microchip.com> <6bccea72-6f2e-4f98-a495-b73ca804775a@kernel.org>
In-Reply-To: <6bccea72-6f2e-4f98-a495-b73ca804775a@kernel.org>

On Fri Dec 11, 2026 at 11:21 AM CET, Matthieu Baerts wrote:
> Hi Jens,
>
> On 10/12/2026 15:00, Jens Emil Schulz =C3=98stergaard wrote:
>> vcap_alloc_rule() picks a rule id by probing ids from 1 and walking the
>> rule lists of every VCAP instance for each probe, so one allocation is
>> quadratic in the number of installed rules. Every lookup by id walks the
>> same lists.
>>=20
>> The id is picked in one vcap lock section and the rule is put on its lis=
t
>> in another, in vcap_add_rule(). Only listed rules are checked, so two
>> allocations in between get the same id. All current callers hold RTNL, s=
o
>> this does not happen today. The sparx5 LPM rules that follow are
>> allocated from a workqueue without RTNL.
>>=20
>> Keep the rule ids in an xarray in struct vcap_control. vcap_alloc_rule()
>> reserves the id with xa_alloc(), or xa_insert() for an id given by the
>> caller, and the slot holds the caller's rule as a tagged pointer.
>> vcap_insert_rule() stores the installed copy in the slot, and lookups
>> skip tagged entries, so they only find installed rules. The API copies
>> rules, so the caller's rule, the installed copy and decoded copies share
>> an id. vcap_free_rule() releases the slot with xa_cmpxchg(), only when i=
t
>> frees the rule that the slot holds.
>>=20
>> xa_alloc() returns the lowest free id, so the assigned ids are unchanged=
.
>> They are capped at INT_MAX, as vcap_lookup_rule_by_cookie() returns an i=
d
>> as an int. An id given by the caller that is in use now fails with
>> -EEXIST instead of -EINVAL.
>>=20
>> Add a kunit test of the id lifecycle.
>
> (...)
>
>> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/driv=
ers/net/ethernet/microchip/vcap/vcap_api_kunit.c
>> index 675289001a00..4e833577ddee 100644
>> --- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
>> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
>> @@ -234,6 +234,7 @@ static void vcap_test_api_init(struct vcap_admin *ad=
min)
>>  	/* Initialize the shared objects */
>>  	INIT_LIST_HEAD(&test_vctrl.list);
>>  	mutex_init(&test_vctrl.lock);
>> +	xa_init_flags(&test_vctrl.rules, XA_FLAGS_ALLOC1);
>>  	INIT_LIST_HEAD(&admin->list);
>>  	INIT_LIST_HEAD(&admin->rules);
>>  	INIT_LIST_HEAD(&admin->enabled);
>> @@ -1690,6 +1691,64 @@ static void vcap_api_rule_insert_reverse_order_te=
st(struct kunit *test)
>>  	vcap_del_rule(&test_vctrl, &test_netdev, 200);
>>  }
>> =20
>> +static void vcap_api_rule_id_test(struct kunit *test)
>> +{
>> +	static u32 keydata[32] =3D {};
>> +	static u32 mskdata[32] =3D {};
>> +	static u32 actdata[32] =3D {};
>> +
>> +	struct vcap_admin admin =3D {
>> +		.vtype =3D VCAP_TYPE_IS0,
>> +		.first_cid =3D 10000,
>> +		.last_cid =3D 19999,
>> +		.lookups =3D 4,
>> +		.last_valid_addr =3D 3071,
>> +		.first_valid_addr =3D 0,
>> +		.last_used_addr =3D 3072,
>> +		.cache =3D {
>> +			.keystream =3D keydata,
>> +			.maskstream =3D mskdata,
>> +			.actionstream =3D actdata,
>> +		},
>> +	};
>> +	struct vcap_rule *rule, *copy;
>> +
>> +	vcap_test_api_init(&admin);
>> +
>> +	rule =3D vcap_alloc_rule(&test_vctrl, &test_netdev, 10000, VCAP_USER_Q=
OS,
>> +			       10, 100);
>> +	KUNIT_ASSERT_FALSE(test, IS_ERR(rule));
>> +	KUNIT_EXPECT_NULL(test, vcap_rule_load(&test_vctrl, 100));
>> +	KUNIT_EXPECT_EQ(test, -ENOENT,
>> +			PTR_ERR(vcap_get_rule(&test_vctrl, 100)));
>> +	KUNIT_EXPECT_EQ(test, -EEXIST,
>> +			PTR_ERR(vcap_alloc_rule(&test_vctrl, &test_netdev,
>> +						10000, VCAP_USER_QOS, 10,
>> +						100)));
>
> Coccicheck is complaining about the PTR_ERR comparisons:
>
>   drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c:1723:3-10: WARNING=
: Consider using %pe to print PTR_ERR()
>   drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c:1725:3-10: WARNING=
: Consider using %pe to print PTR_ERR()
>
> https://netdev-ctrl.bots.linux.dev/build/cocci/results/948949/
>
> Is it possible to avoid that (using a temp variable?), please?

Yes, in v3 the result of PTR_ERR() goes to a local variable
first, and KUNIT_EXPECT_EQ() compares that. ptr_err_to_pe.cocci reports
nothing for the series after the change.

>
> I think it would be cleaner than adding exceptions just for that.
>
> pw-bot: cr
>
> Cheers,
> Matt

Thanks,
Emil
