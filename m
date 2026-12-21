Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868351;
	b=gAyfVGh55douPowPqBht/bzZA7VE02OTgnwJPN8iu6QVzoTUsfi/+QInsuky+Z31beWv
	 px9XLf8dEMoFUym3zhpy0W1kuaogaJAeom9cZe92gzzjVzpwI0T3GvUibIlrfdzL0b2Hv
	 fgzQ+DYjLFrqioGjxOOcgRzqm+asE7agSkTv4kaOrAFiecIhZYgYviUgMfaB2Kv+xviS4
	 LEAQKo8n4qfmyEitcxh0Dz5JjxixtO+EP4JBJxPUGKzW7gkiXltN3LOXuc3kYxXN9p91n
	 J6KUG/9bpGUkwozvv3g9+SZWWdrpTlNHVN1Cz9sZvxeFJkvV24Yeop881ZVPiFPR4Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6/uh80oKSmcebACtCTi4cc5DVujJguB0chlAVyAslIc=;
	b=g+vIxK92Be9CeUOXUTl3OSEeEgOfLTH4AXaHSekmBEv6g11288JLin5KtbjCBl5CgAIB
	 /2pi6wzurdroOO+NDN6W9MYorQE54O9CXae+Aw7LkFu1qTTnH9k0sPFmlGGLEd0oaonUG
	 hJ6/D+pUvuGrCz6NDV4r8p9zyxO6lyXvm4SStEJocPeiFnqYo2109KR53UXjDRcLp4mOr
	 Uwf0v648h2RiCgOO0sg2MPHIo8sDTmzWfDvw5ULxwG++wUCmyIttBdTvCFzqOznbyrnkx
	 e4OAS8FdttvUqeJCPkA4aF+x/Sias/zKylEQRb60syIlAjZaMVCTBb03um54URxNEzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6QLF9KT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A55606A336
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A55606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6QLF9KT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c56afafd76so316753e87.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:52:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868349; cv=none;
        d=google.com; s=arc-20260327;
        b=Mt8zEFHKKGjPB9lmkpPo+T64pEfKNznzr9qyj4Y/WRPNWly69Xv38VmkeGXivBYfNf
         rovHl6xTj8Q4YzidmH+4kqXBEqn5RBFC6BJS082AJLcjRabFjWkBQ66+iydfAekvHKay
         sMCD/pLbz4+4MXYImD1QPJoFozySUrexk0LOQQMtaop3jgPzdiBTVCyAxNzGG/QllPT/
         uP8Ijj6pfKqcnoaZWMY3yqcfQ0v4rf8845RQ/LDy9gdZiVnJVhA4MpHTuz07IzX6ytcM
         HLCRqWlpSH5Xvwkz/iXxkLIb/uNUZQYJKpGOjCsml4Z4yqfA7w6TdjqRbfBbbY09FMyx
         bz5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6/uh80oKSmcebACtCTi4cc5DVujJguB0chlAVyAslIc=;
        fh=rkFwGlIE9V88sRtLUb209NrU39tc64bUGcn3VoeQIJk=;
        b=mD+NcXHg0u/jrBCJwDtx1GlDWNXM5oGDxqjTuz6HHzc02wWfBmH1D3GCgIBfovgKT5
         Y0fadTWO+G3uGeSuYDb2CXxrOUFGxLURN7PRz0baMiwBlNrzFp47CVA9HpyQqPEyQhJi
         VMC5B3ybeS1wu9FSXRwtu2iS/eYlZeRoomnafRnfklMpY4lAcsvBhFycb12UpRhfZyvS
         dz8gCUjBF34wzjkRs4JP7tYBUfY9JHTcncjrPGE4jeS5VenN+0zdz0JwRs6LkqFiZc5j
         rDxsVDc4+pOqKUes2AxpNQGlyI8ijswo3aqNanx9xCpPVqNiagkMNcutupWnD3ghoIMQ
         5dog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868349; x=1798473149; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6/uh80oKSmcebACtCTi4cc5DVujJguB0chlAVyAslIc=;
        b=u6QLF9KTW7YTJDXi+/z3fjclH/+Acxoooz1b7GEn869LCdeJeC8b6W7se1qyklR7jp
         luFgHSUGbKOtVKLdjBazRZBaIdmLl6hTmFFy3+VhDb2F/Q3ypUxQFcEfAKt2DI4Bhot9
         3mcxUtb4aamRy01nNGxwQVMeAo23nIwurz+SxV/ccHV1DXQscaKbVVdkEB8zwJ25qy+S
         dTu9tIKAfCSuvM5BMO5MQWBiivs3HcJX/dvSJaDOGNpB88MI6UAgvgCC0coyTU7AmnpS
         krCYfNuJykS4em3QHO6qA1u6fe1C44BxFoOt2Bk3qpj4EdPQrlIeb3/paY+A589W2JKp
         2AFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868349; x=1798473149;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6/uh80oKSmcebACtCTi4cc5DVujJguB0chlAVyAslIc=;
        b=KwOC9Q/fHjGtUVZpaHH3an7DLnh9mw3Q0vAcQCn9gzzAzdfUXxOkCwrLKS9NeW9fAV
         KH09Y7vJWdZoDEcOB/z3nAlyVwz6I5Yp6/OUUHOnGH9PDG6EjAKKGyusiAnml5TJjn+b
         K32ziHLDZ0j+6Fcib5CqoROnD5BibI/1Fm+LfRxd4PMk8eKSSjjHlcsthBQJQ4HsavJn
         WhbVZJ2jD0YJVkHTC8G8f/ij+wg9m/3UTmurk/qzDLbORbaQr5vfaUzeGez+Vn30NE0a
         2jd5eEiuPWZJg4mubWqfI/iyG4CcHR+A19RKFO9d2q4w8I+qEcN4loqcGH/aEICjIOKR
         BGTg==
X-Forwarded-Encrypted: i=1; AL+hErFfe3/qkWRxUdGJLm8G7KYsUgy674GPNC285p3IMciowCI7DTlgZ4K/50WMwNg3U1Dr0bLIxW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2TxuLfLppEFByZa9a/bShphRryDhAALNe0mXf93svvjQyKSq/
	5czCqypXTrP1ew2n5up0B+OHnV0zChX2Q7sBI3YMdPR65YxteORBzgGJQMLQ9Rb6wzw8htVAy0L
	cCsr98vwl49yUhaVEvQI5w5eWtzTAbEg=
X-Gm-Gg: AZFdTZdNUmooptRvAeLg1euzx42ygsibGV5hq6fUp5k85UTsWgYnv6BnQbQgMZY15Pb
	9i39DS14rHnZcR2CWgoo0sbLbXnLcOKz8CBg48u+2eS+x8s3L79mKUOSDVuGPINgiJS5/4IqR9s
	tZFg2R6UVWMrWTqEywpgQPyWyR/VuGOOcLpjhXG1TgWU+RLZm4dz1zeiuAxQrnKWiuKyGP2uWJH
	qiNWS8wL9uRlWDuHxRP9RZCiplaq1XFupbteETfkyiSmfXs25RAiGows22jVoSPEOxD/KaJ8mSI
	yuxuhYDBQVlMxkHJnIH9I2Kqx9/vWPCFpjRAhfACQNmKtcqCA7xHtNykyMjIz8Qe2vwhBiYQGB/
	suz9g3PD2Y+/jZwZwTbpSxJMRw9poI864GVRGYTDUba1Mkuxrj7QZ3cU4kSlzDk2OXon/4kz7wY
	kvsRg8Lam7lGZrfg==
X-Received: by 2002:a05:6512:b96:b0:5c3:9f38:369b with SMTP id
 2adb3069b0e04-5c59eb604e0mr77745e87.1.1797868349102; Mon, 21 Dec 2026
 07:52:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-2-jameswidner2@gmail.com> <PH0PR11MB5902FF582523042D9569E343F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
In-Reply-To: <PH0PR11MB5902FF582523042D9569E343F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:52:17 -0500
X-Gm-Features: Aa3M54qzY_0zBygfCSaA_tSMkUEYs2PR27Nmai264X3zZgsU81i2_YV7-mc0yb8
Message-ID: <CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com>
Subject: [PATCH iwl-net v2] i40e: restore DCB state when port Tx suspend fails
To: jedrzej.jagielski@intel.com, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Cc: aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, aleksandr.loktionov@intel.com, 
	arkadiusz.kubalewski@intel.com, harshitha.ramamurthy@intel.com, 
	przemyslawx.patynowski@intel.com, avinash.dayanand@intel.com, 
	jbrandeb@kernel.org, mitch.a.williams@intel.com
Content-Type: text/plain; charset="UTF-8"

During a DCB change, the firmware can reject the Suspend Port Tx
command. Before this command, the driver changes I40E_FLAG_DCB_ENA and
sets __I40E_PORT_SUSPENDED. If the command fails, the driver requests
a PF reset but leaves both changes in place.

A dcbnl request can reach this path when firmware LLDP is disabled.
The PF reset does not clear __I40E_PORT_SUSPENDED. As a result,
i40e_vsi_stop_rings() can skip the wait for disabled queues. The
rebuild normally clears I40E_FLAG_DCB_ENA.

Save the old flag value. If the command fails, clear the suspended bit
and restore the flag. Then request the PF reset. The reset service can
start at once. Restoring the flag after that request could overwrite
the value set during the rebuild.

Put this failure handling in i40e_suspend_port_tx(), as requested in
the review. Its only caller, i40e_hw_dcb_config(), saves the old flag
value and passes it to the helper. The VSIs stay stopped for the reset.

I tested the path with KUnit in a QEMU guest. A stub made the firmware
reject the suspend command. Without this patch, the bit and flag kept
the new values. With this patch, the driver restored both values. I
did not test this path on hardware.

Codex Daybreak, DeepSeek 4.1 Heretic, Claude Mythos 5.2, and Claude
Opus 5.5 helped with research and tests. I reviewed this patch and
take responsibility for it.

Suggested-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based DCB")
Signed-off-by: James Widner <jameswidner2@gmail.com>

---
Changes in v2:
- Move the failure handling into i40e_suspend_port_tx(), as Jedrzej
  Jagielski suggested. The caller only saves and passes the old flag.
- Restore the state before the reset request to avoid a rebuild race.
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c
b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..687d2d6d0 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -6869,10 +6869,12 @@ static int i40e_resume_port_tx(struct i40e_pf *pf)
 /**
  * i40e_suspend_port_tx - Suspend port Tx
  * @pf: PF struct
+ * @dcb_ena: I40E_FLAG_DCB_ENA before this reconfiguration
  *
- * Suspend a port's Tx and issue a PF reset in case of failure.
+ * Suspend a port's Tx. If that fails, restore the DCB state saved in
+ * @dcb_ena and schedule a PF reset to recover.
  **/
-static int i40e_suspend_port_tx(struct i40e_pf *pf)
+static int i40e_suspend_port_tx(struct i40e_pf *pf, bool dcb_ena)
 {
        struct i40e_hw *hw = &pf->hw;
        int ret;
@@ -6882,6 +6884,8 @@ static int i40e_suspend_port_tx(struct i40e_pf *pf)
                dev_info(&pf->pdev->dev,
                         "Suspend Port Tx failed, err %pe aq_err %s\n",
                         ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
+               clear_bit(__I40E_PORT_SUSPENDED, pf->state);
+               assign_bit(I40E_FLAG_DCB_ENA, pf->flags, dcb_ena);
                /* Schedule PF reset to recover */
                set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
                i40e_service_event_schedule(pf);
@@ -7013,6 +7017,8 @@ int i40e_hw_dcb_config(struct i40e_pf *pf,
struct i40e_dcbx_config *new_cfg)
         * and suspend port tx
         */
        if (need_reconfig) {
+               bool dcb_ena = test_bit(I40E_FLAG_DCB_ENA, pf->flags);
+
                /* Enable DCB tagging only when more than one TC */
                if (new_numtc > 1)
                        set_bit(I40E_FLAG_DCB_ENA, pf->flags);
@@ -7022,7 +7028,7 @@ int i40e_hw_dcb_config(struct i40e_pf *pf,
struct i40e_dcbx_config *new_cfg)
                set_bit(__I40E_PORT_SUSPENDED, pf->state);
                /* Reconfiguration needed quiesce all VSIs */
                i40e_pf_quiesce_all_vsi(pf);
-               ret = i40e_suspend_port_tx(pf);
+               ret = i40e_suspend_port_tx(pf, dcb_ena);
                if (ret)
                        goto err;
        }

--
2.43.0
