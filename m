Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551921;
	b=fiSWkXCVefVHlJjE4ukPgoDJw90BFuw9mvMvCrY4iFeQUDxOZxLUXXWqhphzK70hdJdd
	 51jFgu6kO2+Puq8w/Qxw2oG92C8RWGaoqLAs681SLamqcb6PD0rn3P8LLhtyyp+IdRiZZ
	 3iXLt5g3ydw7iZG6/nroCLmDQ1Qz/yddbUW3cg76phNSCDuIe1V5S2HI1Xwn5ZQ7FmYik
	 RiYCS9niM4wX+KYpO7sbQfSpW9OoQwFu2fEZUaUne3C7BRXTPVLyiWhKXDo9eudEwpb6d
	 x/Z/JqlfdX2Z25E0uun+ZUBV+aOmUDeJkNN/kJf2IfWu+r4kqPxdfs85yNwQYtLF2HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551921;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hcl8PzOyzCvE1OJy9RAZMN0A8IFIXSLCi/IpJOdN6MA=;
	b=ulwhrsxCEbbJgOqwxMC9AKW3VUWkF9CcZdhTUA9HT2DndYzJb9uwYaSC489BsATR9lA4
	 OWpl1VxCAKgHuuxdRnA7QbEzAgZ+6xfXjPw6T9ielSA4u0HB3zLGZIWwDiV8HeNR68mpR
	 CQKJvk2Oas/TCZT9/uX59LVUjm9uClH9+eOwLEHaWce2lUZWkoVDwkePLwuQ1NcXUOSxN
	 ChdJuqtaM4OrYAvra6DDja0GfFRW5xISO4YdTM+YgiA+AMhyNGbp9uMGKdPfxUajYaMR8
	 po0VinfTxNZ2PdS+SfRqJ80W62GjagOMJB5rWgGkmdMtbgNfbIw8WS1sYeTLXZTavCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ftw5Oc/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA40606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftw5Oc/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A61071F000D9;
	Thu, 17 Dec 2026 23:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551921;
	bh=Hcl8PzOyzCvE1OJy9RAZMN0A8IFIXSLCi/IpJOdN6MA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ftw5Oc/nLcsZNt4RuPbdtZF/4Fu5HDvxoF+qiJQH6HTWOqYfb9ZxwPdNYoJmNTYwC
	 TPnbCS59xXpTF7anKgKhubCBglpmkSIWUplwDWcslfmIZmShbT8U5kw/dfgjxJobJt
	 L9CTZrdCTm8w8CeHwuaidhQndqrNjCiBACtChOgpkMiGQD1YpDD1BrN/V/Cv2stzjx
	 vZS4B1WmxQXOsbM1dp2UijGzF8Me1svzc8FHl1ijwQ742nx3bmAq7tqF2s4k7ryHhb
	 erFWPl/4Hi9OO3A4bLV0nQ6sHFEUeqQZRyL/leul38pNYIIqUOAbHI7qf0RgNLXgUB
	 D0MNRWzYdMEtQ==
Subject: Re: [PATCH net-next] net: dsa: realtek: rtl8366rb: accept the first
 VID above 15
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: luizluca@gmail.com, alvin.sipraga@analog.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, f.fainelli@gmail.com, idosch@nvidia.com,
 kurt@linutronix.de, vladimir.oltean@nxp.com, netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 23:58:40 +0000
Message-ID: <179755192017.3147.5145435231037114195@kernel.org>
In-Reply-To: <20261216-rtl8366rb-vlan-15plus-fix-v1-1-381fcd7cb924@kernel.org>
References: <20261216-rtl8366rb-vlan-15plus-fix-v1-1-381fcd7cb924@kernel.org>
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

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix goes only to net-next, but the bug it fixes is in net,
  mainline and stable.
- [Low] The patch works around rtl8366rb_is_vlan_valid() instead of
  fixing it, so the driver now has two different VID rules.

Pre-existing issues:
- [High] Deleting a VLAN from a port does not remove the port from the 4K
  VLAN table.
- [High] Member-config index 0 is treated as "no PVID", but it can be
  handed out for a real VID.

--

net: dsa: realtek: rtl8366rb: accept the first VID above 15

This patch changes the VID check in rtl8366rb_vlan_add(). It no longer
calls rtl8366rb_is_vlan_valid(), which caps the VID at 15 while
vlan4k_enabled is still false. Instead it checks against the full
RTL8366RB_NUM_VIDS range, so the first VLAN added after boot can have a
VID above 15.

> diff --git a/drivers/net/dsa/realtek/rtl8366rb.c b/drivers/net/dsa/realtek/rtl8366rb.c
> index 2e6ce1261a8c9..51afe26b619df 100644
> --- a/drivers/net/dsa/realtek/rtl8366rb.c
> +++ b/drivers/net/dsa/realtek/rtl8366rb.c
> @@ -1943,7 +1943,8 @@ static int rtl8366rb_vlan_add(struct dsa_switch *ds, int port,
>  	u32 untag = 0;
>  	int ret;
>  
> -	if (!rtl8366rb_is_vlan_valid(priv, vlan->vid)) {
> +	/* The 4K table is enabled below, so accept its full VID range. */
> +	if (vlan->vid >= RTL8366RB_NUM_VIDS) {

[Severity: Medium]
Will this fix reach the trees that have the bug?

rtl8366rb_vlan_add() only exists in net-next, since dfdc032e8c9e ("net:
dsa: realtek: rtl8366rb: Move VLAN handling into the driver"). In net,
mainline and stable, the same check-before-enable ordering is still in
rtl8366-core.c:

drivers/net/dsa/realtek/rtl8366-core.c:rtl8366_vlan_add() {
    ...
	if (!priv->ops->is_vlan_valid(priv, vlan->vid)) {
		NL_SET_ERR_MSG_MOD(extack, "VLAN ID not valid");
    ...
	ret = rtl8366_enable_vlan4k(priv, true);
    ...
}

The notes below the --- say:

  The underlying validation bug predates that move, but it needs to be
  a stable backport.

The Fixes: tag points to b7a9e0da2d1c from 2021, so stable tooling will
try to pick this up. However, the hunk context (rtl8366rb_vlan_add() and
RTL8366RB_NUM_VIDS in rtl8366rb.c) does not exist in any tree that
contains b7a9e0da2d1c, and the patch has no net version.

Would it be better to send a fix for rtl8366_vlan_add() to net, and sort
out the conflict with net-next at merge time? As submitted, mainline and
stable kernels since v5.12 will keep rejecting the first VID above 15.

[Severity: Low]
This isn't a bug, but would it be cleaner to fix rtl8366rb_is_vlan_valid()
itself rather than add a second rule next to it?

When vlan4k_enabled is false, the helper still caps the VID at the number
of member config slots:

drivers/net/dsa/realtek/rtl8366rb.c:rtl8366rb_is_vlan_valid() {
    ...
	unsigned int max = RTL8366RB_NUM_VLANS - 1;

	if (rb->vlan4k_enabled)
		max = RTL8366RB_NUM_VIDS - 1;
    ...
}

But rtl8366rb_set_vlan_mc() accepts any vlanmc->vid below
RTL8366RB_NUM_VIDS. The commit message also says member configuration
indexes are not a VID limit.

The two remaining callers, rtl8366rb_set_vlan() and rtl8366rb_set_pvid(),
only run after rtl8366rb_set_vlan4k_enabled(priv, true) has succeeded. So
the 15-VID branch is now dead code that still encodes the wrong limit. A
future caller that runs before 4K is enabled would bring back the same
failure.

[Severity: High]
This is a pre-existing issue, but this patch relies on the 4K table to
govern VID membership. Does rtl8366rb_vlan_del() ever remove the port from
the 4K entry?

rtl8366rb_vlan_add()->rtl8366rb_set_vlan() ORs the port into the 4K entry:

	vlan4k.member |= member;
	vlan4k.untag |= untag;
	vlan4k.fid = fid;
	ret = rtl8366rb_set_vlan_4k(priv, &vlan4k);

rtl8366rb_vlan_del() only walks the 16 member config slots:

	for (i = 0; i < RTL8366RB_NUM_VLANS; i++) {
		struct rtl8366rb_vlan_mc vlanmc;

		ret = rtl8366rb_get_vlan_mc(priv, i, &vlanmc);
		...
		if (vlan->vid == vlanmc.vid) {
			/* Remove this port from the VLAN */
			vlanmc.member &= ~BIT(port);

It never calls rtl8366rb_get_vlan_4k() or rtl8366rb_set_vlan_4k().

After "bridge vlan del dev lanX vid N", does lanX stay a hardware member
of VID N in the 4K table? If so, frames for VID N would still be
forwarded to and accepted from that port.

The third loop in rtl8366rb_obtain_mc() recycles member config slots of
VLANs that are still live. If VID N's slot was recycled for another VID,
rtl8366rb_vlan_del() finds no match and returns 0 without changing
anything in hardware.

The same add/del asymmetry was in rtl8366_vlan_del() in rtl8366-core.c
before the code was moved into this driver.

[Severity: High]
This is a pre-existing issue, but does the scenario in the commit message
end up with a working PVID?

rtl8366rb_reset_vlan() zeroes all 16 member config entries at setup. The
second loop in rtl8366rb_obtain_mc() then gives index 0 to the first VID
added after boot:

		if (vlanmc->vid == 0 && vlanmc->member == 0) {
			...
			return i;

On a freshly booted VLAN-filtering bridge, "bridge vlan add dev lanX vid
100 pvid untagged" leads to:

rtl8366rb_vlan_add()
  rtl8366rb_set_vlan()        /* VID 100 goes into MC index 0 */
  rtl8366rb_set_pvid()
    rtl8366rb_set_mc_index(priv, port, 0)

rtl8366rb_set_mc_index() treats index 0 as meaning there is no PVID:

	pvid_enabled = !!index;
	...
	rb->pvid_enabled[port] = pvid_enabled;
	...
	if (dsa_port_is_vlan_filtering(dsa_to_port(ds, port)))
		ret = rtl8366rb_drop_untagged(priv, port, !pvid_enabled);

RTL8366RB_VLAN_INGRESS_CTRL1_DROP(port) sets two bits: one drops untagged
and priority-tagged frames, the other drops C-tagged frames with VID != 0.

Won't the port with PVID 100 then drop the untagged traffic its PVID
should classify? rtl8366rb_set_pvid() still logs that the PVID was set and
returns 0. Later calls to rtl8366rb_vlan_filtering() also reuse the stale
rb->pvid_enabled[port].

The workaround in the commit message (add VID 2 first) only worked because
VID 2 took index 0. The !!index encoding is older and caused the same
problem for a first PVID VID of 15 or below. Even so, the case this patch
now accepts still leaves the port without a working PVID.

>  		NL_SET_ERR_MSG_MOD(extack, "VLAN ID not valid");
>  		return -EINVAL;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-rtl8366rb-vlan-15plus-fix-v1-1-381fcd7cb924%40kernel.org
