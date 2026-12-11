Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001419;
	b=5J4O11cNAQWcrXBA6wAake+MdhGLh/8mroRu4rn6fLTFy9xR7PoAauJj35mA0rrP4MRw
	 BS06bPq19wMQKbR/mHv4DsMFad1ZdlKPAGLgdjWuYpkE9VTqA4ICG0ZkxY2hQNhQ5QSt9
	 3RUS9sAlEqOpDk9Z9fgTRmTIv5fYzZ6EFE7w3de7gWBc658yaFNlXgk3p4u6lhfkVYaI6
	 YWBAYqxwAyzi+eP2pnxO3MDxjJekV4fEXtShG68miZZ5M8Z+395qQAkcJVs+EdfqExubJ
	 9rXGdP+F1FrJziwAaUuB+iri4fXdXVztSnwWl6fmfgPdW+6b89E/sc5Nz9G7+O70XBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001419;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wiPsJRupv8fySKRrQjEilZMgZO3pqDMaTz8Xh+msSm8=;
	b=qpQr0ZlVLMoFclUGpqDlqmAl4mrh88JQuUW0rcUicPzi9BfaTG0WBo5DWn47OJfa9U8w
	 rugRpNQTxox3+MFAlkVH9ww7YAEV63BBgts4jhsOJAsAzwyJqs+eHbPtx9rnXuwenzJlW
	 kYU8lnzhKP6RoNhD0OxzhhxpAaC3qTXTDok5hA1Aij14YWhpfZDfELP/em3HYRJkgo16l
	 mh6SP/klcL9JZmb73WjXAlw12U6h09zFZXoodo9ZwBlOAnyR2j6LQbxp8+T3H3Tw4xgRh
	 A9eND8FvOmD417NT/63Bx2SRI91axI9ds8jII3i95U5//Daz4YgARhpliGhIRpLbWAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=xwkxusyy3jdw5oyahyknh7dnma.protonmail2 header.b=eTJwZnLC;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066BB606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=xwkxusyy3jdw5oyahyknh7dnma.protonmail2 header.b=eTJwZnLC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=xwkxusyy3jdw5oyahyknh7dnma.protonmail2; t=1797001406;
	x=1797260606; bh=wiPsJRupv8fySKRrQjEilZMgZO3pqDMaTz8Xh+msSm8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=eTJwZnLCTA2jeKKrAcPNjaAgK9hbUgMnYzxXv3GlBO68TNsFp8fvLaZiB4Hn6iy+u
	 TrMbB72ERt2e47Cx+1egj3ItRuOPSknKG4wK93WNGVDrh9E6h6TNxVkYFbVnN/A54X
	 Vc1q/uCD6APUl+8o3zgf37yvc+BljbcMzQmqVWRPHJlykkZarbywo/P6NK2j9IGzdw
	 FWSGXjmP4zztwB6af6KFyeTMNgZf6G7z06uNj/XUtwcNRA501pcqlt5B7w7awSnQ2n
	 ZHG2W3uzJIFZ3jynmlsCGptcZhD0LJVVgf9jGLJppjN1xTVA4ZweqidbjosK78rgkp
	 7taKWCPExOBGA==
Date: Fri, 11 Dec 2026 15:03:21 +0000
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
From: contectforbusiness@proton.me
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] net: rtl8139: write computed PM-enable value to Config1 in probe
Message-ID: <2AcLHJz8aQBZI5ild682aHouW7h8GyZtB30eT5QjDv-it37NdhwsgakI-4J8Gu6aqCvcTC-8RGMRubriZuWEow6KKqEf-NQXUp6PNvQ0jr0=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 2e58bf75a276dead9a42f0d141b5902d41251035
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

    In rtl8139_init_board(), for chips CH_8139B and later, probe reads
    Config1 into tmp8 and computes the desired value in new_tmp8:
    clear LWAKE on HasLWake chips and set Cfg1_PM_Enable. It then
    compares new_tmp8 against tmp8 and, under Cfg9346 unlock, writes
    Config1 back -- but writes the unchanged tmp8 instead of
    new_tmp8. The computed fixup is therefore a silent no-op:
    Cfg1_PM_Enable is never set and LWAKE is never cleared by this
    path, leaving PCI PM/wake behaviour at whatever firmware left
    behind. The adjacent Config4 fixup correctly writes its
    modified value.
   =20
    Write new_tmp8 to Config1 so the intended PM-enable fixup
    takes effect. No other Config1 write in probe changes: the
    pre-CH_8139B branch already writes its modified tmp8, and the
    only other Config1 write is inside #if 0 in
    rtl8139_check_media().
   =20
    Testing: verified by code inspection against current mainline
    (the write of the unmodified tmp8 under Cfg9346 unlock is dead
    code as written; the adjacent Config4 fixup writes its modified
    value). A guest A/B check was not possible on stock QEMU: its
    rtl8139 model (PCI rev 0x20) is claimed by 8139cp before the
    8139too init path, and its TxConfig HW_REVID matches no
    rtl_chip_info entry, so the CH_8139B-and-later branch
    containing this write is not taken on that model.
    checkpatch --strict: 0 errors; git apply --check clean
    against 36727e33dc6a.
   =20
    No Fixes tag: no introducing commit is identified from the
    available evidence (shallow tree; GitHub commit search for
    new_tmp8/Config1 returned no commits). No syzbot report known.
   =20
    Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
    ---
    =C2=A0drivers/net/ethernet/realtek/8139too.c | 2 +-
    =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
    diff --git a/drivers/net/ethernet/realtek/8139too.c b/drivers/net/ether=
net/realtek/8139too.c
    index 8241bcf..e641d53 100644
    --- a/drivers/net/ethernet/realtek/8139too.c
    +++ b/drivers/net/ethernet/realtek/8139too.c
    @@ -863,7 +863,7 @@ match:
    =C2=A0=09=09new_tmp8 |=3D Cfg1_PM_Enable;
    =C2=A0=09=09if (new_tmp8 !=3D tmp8) {
    =C2=A0=09=09=09RTL_W8 (Cfg9346, Cfg9346_Unlock);
    -=09=09=09RTL_W8 (Config1, tmp8);
    +=09=09=09RTL_W8 (Config1, new_tmp8);
    =C2=A0=09=09=09RTL_W8 (Cfg9346, Cfg9346_Lock);
    =C2=A0=09=09}
    =C2=A0=09=09if (rtl_chip_info[tp->chipset].flags & HasLWake) {
