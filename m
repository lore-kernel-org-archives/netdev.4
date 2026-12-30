Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671320;
	b=Tz+X1It62CXpPyVtDep/hKqZT/6pDU9F8iNrwfw/W0fEY4q4m6kXHEhwn2pkRXqSEO8k
	 UkbMY4N50g20RpZSgILQYHXjF7BfsfmSg1dahbe0v522/VCnCip3h5MbklKwW3DGBG9Jg
	 kypOA4h6HWaOIALpL3k44JDq1p2iWctb0hApuh5Tlxq4Fv5r35+9QN1wWfLvBbV0Y0xeC
	 HCIPsYHl9lFfUu1OsTR7OC6h36AzWMJ0YoIgzPsRy9QsljXipQ/i4pW7zXwxZsych7ves
	 ISuHa8G7TTM+26RrBhutZTq8MsEq7T+LjZ0wX9KIAM8Wf6E+/7AseO0UOKYduEOjZCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671320;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G4BMFYgqwB/LnpdaZ7sym3OQ+Z8ck1aD7QGwhjDHCgo=;
	b=y86BUPsUFsXiGa67yK+/uOUROGbiMxRosbfKUSt9PWfaqeY7LTobRR7m19NGCzySaIVu
	 cAABBNdLJyHTQLkJ/DOiac04Jhp/YsdwZk39RUHUb4ewCYHbeP9/+wcDT6BLavobJ7tON
	 +P6odqo6Q/Alph4X75KKwSfXt99Ot0foTTmo1ing+LQSGwO2meWsj53PKmkWOdiqRvtUL
	 q9ZAB/SI3vkKG30Q0sRc503/j0F4GSnjNdK5xHQRDEyaLVbfqljmhAdzRFfPx5YNiX63g
	 eDYElEMQ6dY1af7IuBZ6jdyezFBzlVO/hoH/jr3GIofJSn74MvzTjL4rrDL7GzvT4ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbF3EYs+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E46606A68A
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 22:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbF3EYs+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83961F000DA;
	Wed, 30 Dec 2026 22:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671320;
	bh=G4BMFYgqwB/LnpdaZ7sym3OQ+Z8ck1aD7QGwhjDHCgo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FbF3EYs+0H9bXe//lX7c9rDkw2VgKFpNLDIkHoTnmhPTG7rnjxzkSkWYbjZJRAPaD
	 qpGW9rjiD2TU8pTFPXp1LMZKiF97tlggvAm/VTZvEv3minYgO4Xl4dSZGGyzrnl31H
	 +KqG9JdwaW3i1Tr/6aTmjdR7pmS3b8mzjiSbSbfitGuXRCH7qxKx9dhlIC4n0TWlA/
	 fiqPRU2w5zrWNJ9mSXYngC61WjLcGvz7KSGHpKkdNAC7D+Qjvx4tAITlc7t+AX9Dmk
	 cwFtoZZ0gIeU/KE1+KRzxxsrcB/RDZwtM1fDst8g1TyNXiqD+QQsejYHZEWFRefvGW
	 w1c8iotz1XWng==
Subject: Re: [PATCH net v2 2/2] net: dcb: include all matching priorities in
 the APP mask
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: o.rempel@pengutronix.de, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 tgraf@suug.ch, andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org
Date: Wed, 30 Dec 2026 22:55:19 +0000
Message-ID: <179867131928.2435140.12936621791192480281@kernel.org>
In-Reply-To: <20261228-dcb-app-mask-v2-2-77f6b3258096@kernel.org>
References: <20261228-dcb-app-mask-v2-2-77f6b3258096@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 6 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] On cxgb4 with IEEE DCBX, returning every matching priority
  from dcb_ieee_getapp_mask() (net/dcb/dcbnl.c) exposes stale APP…
- [Medium] After this patch, connection setup and the DCB event handlers
  in the Chelsio iSCSI drivers disagree on which priority to use.
- [Medium] With more than one IEEE default-priority APP entry, ixgbe's
  cached adapter->default_up can now disagree with the priority…
- [Medium] The new loop in dcb_ieee_getapp_mask() (net/dcb/dcbnl.c) ORs
  BIT(itr->app.priority) for every matching entry without checking…
- [Medium] With two IEEE FCoE APP priorities configured, ixgbe and the
  FCoE initiator can now pick different ones.
- [Medium] net: dcb: unbounded priority shift in dcb_ieee_getapp_mask()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  dcb_ieee_getapp_mask() can mix priorities of different network devices…
- [Low] This problem wasn't introduced by this patch, but dcb_setapp(),
  dcb_ieee_setapp() and dcb_ieee_delapp() pass an on-stack struct…

--

net: dcb: include all matching priorities in the APP mask

This commit makes dcb_ieee_getapp_mask() walk the whole APP list and return a
bitmap of every priority matching the device, selector and protocol, instead
of only the most recently added one. It also updates the kernel-doc to
describe the bitmap result. Both DSA and non-DSA callers of the exported
helper see the new behaviour.

> diff --git a/net/dcb/dcbnl.c b/net/dcb/dcbnl.c
> index 95250658ecc15..047e895af4bcc 100644
> --- a/net/dcb/dcbnl.c
> +++ b/net/dcb/dcbnl.c

[ ... ]

> @@ -2107,9 +2107,12 @@ u8 dcb_ieee_getapp_mask(struct net_device *dev, struct dcb_app *app)
>  	u8 prio = 0;
>  
>  	spin_lock_bh(&dcb_lock);
> -	itr = dcb_app_lookup(app, dev->ifindex, -1);
> -	if (itr)
> -		prio |= 1 << itr->app.priority;
> +	list_for_each_entry(itr, &dcb_app_list, list) {
> +		if (itr->app.selector == app->selector &&
> +		    itr->app.protocol == app->protocol &&
> +		    itr->ifindex == dev->ifindex)

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
dcb_ieee_getapp_mask() in net/dcb/dcbnl.c mix priorities from two different
devices that share an ifindex in different network namespaces?

dcb_app_list is a single global list, and dcb_app_add() records only the
numeric ifindex:

    entry->ifindex = ifindex;

The ifindex is unique only within a namespace, since dev_index_reserve()
allocates from net->dev_by_index. A device moved between namespaces can be
given an ifindex that is already used elsewhere.

The accumulation widens the effect. If one device has priority 7 and a device
with the same ifindex in another namespace then adds priority 2 for the same
selector and protocol, the second device now gets BIT(7) | BIT(2). A consumer
that takes the highest priority, such as DSA, would select 7. Previously the
second device got only its own newest entry at that point.

Would it make sense to add a namespace or device identity to struct
dcb_app_type, and match on it in all the helpers that walk this list?

> +			prio |= BIT(itr->app.priority);

[Severity: Medium]
Can the shift in dcb_ieee_getapp_mask() be reached with a priority that
is out of range, now that every matching entry is accumulated?

itr->app.priority is a u8 and nothing here checks it against
IEEE_8021QAZ_MAX_TCS. A value at or above BITS_PER_LONG makes the BIT()
shift undefined and can trigger a UBSAN shift-out-of-bounds splat. A
value from 8 to BITS_PER_LONG - 1 is silently lost when the result is
stored in the u8 prio.

There appear to be at least three ways to get such an entry into
dcb_app_list:

  - dcbnl_app_table_setdel() validates the selector but not
    app_data->priority, and dcb_ieee_setapp() stores it unchanged.

  - dcbnl_setapp() takes a CEE priority bitmap (0..255) and passes it to
    dcb_setapp() when the driver has no setapp callback, as with
    dsa_user_dcbnl_ops and ixgbe_dcbnl_ops. DCB_APP_IDTYPE_PORTNUM has
    the same value as IEEE_8021QAZ_APP_SEL_ETHERTYPE, so a CEE entry can
    match an IEEE lookup.

  - cxgb4_dcb_state_fsm() computes ffs(fwap->user_prio_map) - 1, which
    becomes 255 in the u8 if the firmware reports an empty map.

The missing check is older than this patch, but previously only the
first matching entry was shifted. Now an older bad entry behind a valid
one also contributes. For example, with a CEE bitmap of 0x80 behind an
IEEE entry of priority 3, the old code returned BIT(3). On x86-64, where
the shift count is typically masked, the new loop can return
BIT(0) | BIT(3), and callers that take the lowest set bit would then
pick priority 0.

If the only match has a priority from 8 to BITS_PER_LONG - 1, the mask
is still 0 and the DSA callers in net/dsa/user.c go on to evaluate
__fls(0), which is undefined as well.

The other helpers in this file that build masks or maps from these
lists, such as dcb_ieee_getapp_default_prio_mask() and
dcb_ieee_getapp_dscp_prio_mask_map(), already test:

    itr->app.priority < IEEE_8021QAZ_MAX_TCS

Could the same condition be added to this loop? That would not cover the
__fls(0) case, so should out-of-range IEEE priorities also be rejected
in dcbnl_app_table_setdel() or dcb_ieee_setapp(), perhaps as a separate
patch?

[Severity: Medium]
Can this now expose stale APP entries that cxgb4 never removes, so that
Chelsio iSCSI connections use a priority the switch no longer advertises?

In drivers/net/ethernet/chelsio/cxgb4/cxgb4_dcb.c, the entry is added using
the bit index:

cxgb4_dcb_handle_fw_update() {
    ...
    app.priority = ffs(fwap->user_prio_map) - 1;
    ...
}

but the delete uses the raw bitmap as the priority:

cxgb4_dcb_cleanup_apps() {
    ...
    app.priority = dcb->app_priority[i].user_prio_map;
    app.selector = dcb->app_priority[i].sel_field + 1;
    err = dcb_ieee_delapp(dev, &app);
    ...
}

A non-zero bitmap is always larger than the index of its lowest set bit, so
the delete never matches the entry that was added. The loop then breaks on the
error, leaving later entries in place too. A firmware update without a link
drop also adds the new priority without deleting the old one.

If the peer moves iSCSI (TCP port 3260) from priority 3 to priority 5, the
list holds both entries and the mask becomes BIT(3) | BIT(5).

get_iscsi_dcb_priority() in drivers/scsi/cxgbi/cxgb4i/cxgb4i.c and
cxgbit_get_iscsi_dcb_priority() in drivers/target/iscsi/cxgbit/cxgbit_cm.c
both take the lowest set bit, so they would pick the stale priority 3. Before
this patch the newest entry, 5, was returned and the leftover was hidden.

The cxgb4 cleanup mismatch is older than this patch, but the wrong iSCSI
priority in this sequence looks new. Should cxgb4 delete with
ffs(user_prio_map) - 1, and drop the old entry on update, before or together
with this change?

[Severity: Medium]
Do connection setup and the DCB event handlers in the Chelsio iSCSI drivers
still agree on the priority after this change?

Setup goes through get_iscsi_dcb_priority() and
cxgbit_get_iscsi_dcb_priority(), which now select the lowest configured
priority. The event handlers use the priority carried in the event, which is
the newly added one. From drivers/scsi/cxgbi/cxgb4i/cxgb4i.c:

cxgb4_dcb_change_notify() {
    ...
    priority = iscsi_app->app.priority;
    ...
    if (csk->dcb_priority != priority) {
        iscsi_conn_failure(csk->user_data,
                           ISCSI_ERR_CONN_FAILED);
    ...
}

With IEEE DCBX and connections running at priority 3, adding a second iSCSI
priority 5 raises DCB_APP_EVENT with priority 5. The handler sees 3 != 5 and
fails the active connections.

On reconnect the mask is BIT(3) | BIT(5), so setup chooses 3 again. The
connections are dropped, but the new priority never takes effect. Previously
setup would have chosen 5 and matched the notifier.

The target side looks the same. cxgbit_dcb_workfn() passes the event priority
to cxgbit_update_dcb_priority() in drivers/target/iscsi/cxgbit/cxgbit_main.c,
which queues an empty skb that ends the receive loop of any connection with a
different priority.

Should these handlers query the mask again and compare against the priority
that setup would select?

[Severity: Medium]
With more than one IEEE default-priority entry, can adapter->default_up in
ixgbe now diverge from the priority programmed in the per-VF VMVIR registers?

ixgbe_dcbnl_ieee_setapp() in drivers/net/ethernet/intel/ixgbe/ixgbe_dcb_nl.c
sets both from the newest priority, without consulting the mask:

    adapter->default_up = app->priority;
    ...
    if (!vfinfo->pf_qos)
        ixgbe_set_vmvir(adapter, vfinfo->pf_vlan,
                        app->priority, vf);

On link-up, only default_up is recomputed, and this patch changes that result
from the newest priority to the lowest:

ixgbe_watchdog_link_is_up()
  ixgbe_update_default_up()
    adapter->default_up = (up > 1) ? (ffs(up) - 1) : 0;

With SR-IOV active and VFs without pf_qos, consider this sequence:

    add default priority 3
    add default priority 5     default_up = 5, VMVIR = 5
    link down, link up         default_up = 3, VMVIR = 5
    delete priority 5          default_up = 3, VMVIR = 5

The last step skips the VMVIR rewrite because ixgbe_dcbnl_ieee_delapp() checks
this first:

    adapter->default_up == app->priority

Does the NIC then keep inserting the deleted priority into VF traffic until a
VF reset or another default-priority change?

After the link flap, ixgbe_get_vf_queues() in ixgbe_sriov.c can also report a
default queue from the traffic class of priority 3 while VMVIR tags frames
with priority 5.

Could setapp program the priority derived from the mask, or could the link-up
path rewrite VMVIR when default_up changes?

[Severity: Medium]
Should this loop skip entries whose priority is out of range?

itr->app.priority is a raw u8 from netlink. dcbnl_app_table_setdel() validates
the selector but not the priority, and dcb_ieee_setapp() stores it unchanged.

Values at or above BITS_PER_LONG make the BIT() shift undefined, and values
from 8 to BITS_PER_LONG - 1 are lost in the u8 accumulator.

The missing netlink check is older than this patch, but the new loop appears
to add two effects.

An older invalid entry can now affect the mask when a newer valid entry
exists. If priority 71 is added and then priority 3, the previous code
returned BIT(3). On x86-64, where the shift count is typically masked, the new
loop can return BIT(7) | BIT(3), and __fls() in DSA would select 7.

A DSA port with a valid entry can also accept an invalid one. If priority 3
exists and priority 8 is added, the mask used to be 0, giving an undefined
__fls(0) result that the driver bound check could reject. Now the mask is
BIT(3), so the driver call succeeds and the invalid entry stays in the table.

If the invalid entry is the only match, dsa_user_dcbnl_set_default_prio() and
dsa_user_dcbnl_add_dscp_prio() in net/dsa/user.c still call __fls(0), as
before.

dcb_ieee_getapp_default_prio_mask() in the same file already filters:

    itr->app.priority < IEEE_8021QAZ_MAX_TCS)

Could the same check be added here, with out-of-range priorities also rejected
at the netlink or dcb_ieee_setapp() boundary?

[Severity: Medium]
With two IEEE FCoE priorities configured, can ixgbe and the FCoE initiator now
select different ones?

ixgbe_dcbnl_ieee_setapp() in drivers/net/ethernet/intel/ixgbe/ixgbe_dcb_nl.c
keeps the current priority while its bit is in the mask:

    if (app_mask & BIT(adapter->fcoe.up))
        return 0;

fcoe_dcb_create() in drivers/scsi/fcoe/fcoe.c takes the lowest set bit:

    fcoe_prio = ffs(up) ? ffs(up) - 1 : 0;

If priority 5 is added first and priority 4 second, and an FCoE interface is
then created, ixgbe stays on 5 while fcoe sets skb->priority to 4. Previously
both saw only priority 4 in this sequence and agreed.

When the two priorities map to different traffic classes,
ixgbe_select_queue() picks a queue from the traffic class of fcoe.up, while
ixgbe_xmit_frame_ring() takes the tag from skb->priority. Frames tagged with
priority 4 would then leave from the queues of priority 5.

ixgbe_hpbthresh() also applies the FCoE jumbo frame size only to the packet
buffer of fcoe.up's traffic class.

Can this break the lossless PFC behaviour that FCoE relies on? The commit
message describes the two selection policies separately, but does not mention
the mismatch between them.

[Severity: Low]
This isn't a bug introduced by this patch, but is event.dcbx passed
uninitialized to the dcbevent notifier chain when a device has no getdcbx
callback?

dcb_setapp(), dcb_ieee_setapp() and dcb_ieee_delapp() in net/dcb/dcbnl.c all
follow this pattern:

    struct dcb_app_type event;
    ...
    if (dev->dcbnl_ops->getdcbx)
        event.dcbx = dev->dcbnl_ops->getdcbx(dev);
    ...
    call_dcbevent_notifiers(DCB_APP_EVENT, &event);

dsa_user_dcbnl_ops in net/dsa/user.c provides ieee_setapp and ieee_delapp but
not getdcbx, so adding or deleting an APP entry on a DSA user port reaches
this path.

If a Chelsio iSCSI module with DCB support is loaded, its handler then
branches on the field, for example in cxgb4_dcb_change_notify():

    if (iscsi_app->dcbx & DCB_CAP_DCBX_VER_IEEE) {

No functional effect was found for DSA ports, because the handler later
returns NOTIFY_DONE for devices that are not cxgbi ports, but KMSAN could
report the branch.

Would initializing the event with struct dcb_app_type event = {}; in these
three functions be reasonable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-dcb-app-mask-v2-0-77f6b3258096%40kernel.org
