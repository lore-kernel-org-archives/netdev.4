Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798653216;
	b=kbdLQYxzl1+uhM3XmLM2FDe6eawQ8YWG0GB9r8eexPTr2zWDhO3LixAfmdWti8qzIUTB
	 R8sVMvJ/0ScBqbui2UjAg4mFSjjEfHmDs5FvIKtVfUHLduKmBv+iXg5Mg8IIYe8AccN5b
	 2fG9454WklfEreoCgt2uPCAS/uqayYyjSWmBORKIJGmywK4ifuuTIkCb4uzmlSrT6LjZ4
	 MwDB/+Vc1nHQNLjImZhBh4Ub1GcHKkYG4PY1P5QLn0ExNIPfM7Y4CiPGKG8tyFVf2oYh0
	 i6tZnODmuc6jERfv7T6zagS8NZbx28g+mZbl1jU3YH5yvPFhLcqZ532L72qZlatWlYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pOGQ0f9YgjMDLJzwDG+1ooaqN6x3nXjcSiMUepYRZlE=;
	b=xkzhLlnlG7H9BLdcCv2owj3dXCRRKAYWc0ITfmfX7LyCd+qCteRl/nqBWV/6Fb5kagrF
	 ICZ89kEH7buKBeCT2OLhOF8U2QUz3j6XaVszh3H7ZwL9THiWIk4/MrCQB4shz55GrDwcq
	 d7rb7wM2VvnKrPuZ9cCJu04DV5JCk4bEoc0WidRqMA1yzFURAJLAinbvw0URezRn2nzgG
	 s2AcZkeHbxhTrMe+GcxpABc561fdHLsvzSC6VTRBHRWdIDKdxb5VV1pU/5+lY24JGZm3g
	 0GFZj0TC4lnUZmLTD3RvXeEuzkfYJcSz8dgDvKCVUD8pLmijihV8wF5f78JTC2nZu6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpTAHNbP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F371F606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F371F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpTAHNbP
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b7e7436bbeso61247067b3.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:53:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798653215; cv=none;
        d=google.com; s=arc-20260327;
        b=EGgdCFNWiCUL9sY/aJ+11D5+TF1IxfWrp025RcEM3kTqR0E7VdFKy5DcW8f3gEwGZG
         6RPfa8I9e2A/getUnec4YbdBRm78eJVRpOlpagHOpgv6RPRsfhP2dl3pd1QPyyEJh1hN
         WJ5kaJe+PHKg9L2Dj4bObSF3GZPGXXfYZ20MKGQeMC6aDHmL8lk2TCVgy/B4DfW9jEB2
         tJagRABdVHMokaUzn7GPi9Iqb4Yj3oYUrcIg1jkrJLqgLcoa+ZIyOx5cJT/MB2Qzz2kA
         OHNlRrYXpikEeXaOJyGq3qrplxeQCjCzGa9LjOVxTaIY67fdKL7BcOXt2Dn4LG8oLtOu
         i0mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pOGQ0f9YgjMDLJzwDG+1ooaqN6x3nXjcSiMUepYRZlE=;
        fh=53DVoTb7eBEc+H5dFCHFpV/ZHAS6e9aS1gUllEw9ySE=;
        b=kpYBY/VtB6zXEywNmWDAyeF8450XBWXXqXQz/PgSWK7BNcpkBpZBIVg1q/SFaT1vyp
         iR4AcVCbWtnLmiarYmuXCn2nzkDXCyeTfyhozYzMbCMNdGE6s+hYsSvioH8kJErC1UKw
         aky6lV3XKPLK7XLU0PplJkjqKOIA9E9Qx7g1urs9WzmwEpDrS1REMxRbjdPHGjHfA4us
         PKo29O+eWai1NxZPl0p9LnNwgNwU5/j475bC+L/wnd+qUImdgO22OjV+hN5C6+pACnvd
         0DBsDwtelCzf2l/1YCzv71B5LCFVnmDGv4yVw5GIret4YC2Sgh4g1eOBETqONkY9LQXV
         HETA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653215; x=1799258015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pOGQ0f9YgjMDLJzwDG+1ooaqN6x3nXjcSiMUepYRZlE=;
        b=mpTAHNbPwsdeYfk2aG/suSvTFC0H/uSgHvr8DxRSpmP1Aj+41N7de+dndPeHCxTtwA
         WNcFsnCLGvMw00Ff1MFM+lAGH/bulKglMzFYA+6evJQWAgNVDlRLIhOfP2vCVI3JNuib
         ri8DmahdLBpgVnl2jQGVhwsJyJa6AjOAxccyGi/08GJ5VZHwKbrbLuY7/XUi2BBFBFJ5
         Zo0Amr5nkM72eXrqM+c6PJzSeQNGyop2+dE5nEDC9pdMcBpZfLIeu0x/iF/AhgshgHP3
         c/nChUfz7EDpKnA1ggr0vVKZSQkpUiSX58goWvh8JDWS/bD7dpVnUzz+NSZVtKQ1RLIz
         fHVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653215; x=1799258015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOGQ0f9YgjMDLJzwDG+1ooaqN6x3nXjcSiMUepYRZlE=;
        b=rnPmG7Vm8RXhYCwLsA0K4dWSVy18gqMn8UeN0LwppwqgkNMkrRKlRU1jZ1UZvDnFrY
         hfjG12UQpHCjNX810lgudMKYJtKfTvzhAMvCE8MviLMTzSO+kfQZsJT6dQvPNreAArA1
         shoE9Ho/x3PrSc0KH2MVRV4nBOUyT6ztzKKU3h0B1McbjuIk40AG0RKk9CQY4ChkJ9ur
         1txwk2M7SKLLlhTKTYONdwfRMvhYI9iE5z1p6pynt6d7mHxsnosFdK5forfqZCeRYR0+
         B6LCj7WlGWuhpfdyPD3z1ZCP9j1LiFXWm02obUxEFveJBTDWksEXKfb1eot1hmnvnEHM
         i3tg==
X-Forwarded-Encrypted: i=1; AL+hErFrlXUUcGuIgamWCU8NpP9BS6rBQVoSl3IMUcCOoiaVdwla/b48siF8ndVDgGpZcWGjf0+aKKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGtuSqgSrhzJTkG8xv5JJU3TXKyBEVYQora2TJ1BRfdPtEgL1l
	bQYWRQiHox9UIRAhgd2hXk0UXuI99KOOt/dZEsVkmMo5i9uzvfrg2AZJTNcjPzu68oBOaXXlDRK
	5kyPnMkxT5hVsYl8figzoB1f5ue0NTsIg3HM+y4M=
X-Gm-Gg: AZFdTZfrQSCBCjYdnFkcy4JkIN4mv4RKQLH1qoBGf+A9zjD3/jipw3ClgUU3Zn/js8H
	2n5iDdu5SgS5zr0IDbmA3ICDGFYaLStupytfZdPXTtISZ/gKJ1EvbhWPpoXsIMK1gkI9GJDsLNf
	ZxVd9R1SEZsEMW3xXzMt+GfiAmr+iq/l1BmDRF6yKraVAM4zj5w7MlPxCaN5RmPhy2FxtIHyrWx
	21mSIlcpMhOCwhqu0PsOLBziPulZy2pOTy2DWXGU7hXWW76weyAd612dc0+nLPHjMyHrWnQr3EC
	biC+iVcNHfrGn/0lsmwm1RJLowiz0m/abiwb7R3CpNJn1wItjzfVwQxHVkfL+P5NiKzmIuTtcRx
	ifplCwP2nMADs10JYgZRnN7y/SXS/nEM299ksg9s97Mvl5WdK7wVGmS0g19afOO389gU8u55Bss
	7m8GNFwgMg8IH2ms0=
X-Received: by 2002:a05:690c:e691:20b0:8b4:deb1:4aee with SMTP id
 00721157ae682-8b919097566mr44496297b3.14.1798653214797; Wed, 30 Dec 2026
 09:53:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226114037.492521-4-bestswngs@gmail.com> <179860216436.2435140.10124923097756660623@kernel.org>
In-Reply-To: <179860216436.2435140.10124923097756660623@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 31 Dec 2026 01:52:58 +0800
X-Gm-Features: Aa3M54o0ZrkAC26Zjl4vO_1KzLcUEk44vkogi65P3PT97s5976qlUpdAEg6sdrY
Message-ID: <CANgPUi15sNSxz3PDRMJCYYdaFUV=2PLSsjaboHYhm_B13UTbbw@mail.gmail.com>
Subject: Re: [PATCH net] vlan: require skb->data at mac_header in __vlan_insert_inner_tag()
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org, co+48333d2905a05204@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 11:42=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 (1) =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch does not fix the caller that the commit message
>   blames.
> - [Low] The Signed-off-by trailer in the commit message has a stray full-
>   width parenthesis after the email address: 'Signed-off-by: Weiming Shi=
=E2=80=A6
> - [Low] The kernel-doc for __vlan_insert_inner_tag() and its wrapper
>   __vlan_insert_tag() in include/linux/if_vlan.h was not updated for the=
=E2=80=A6
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but skbs with
>   mac_len > ETH_HLEN still pass through the bridge whenever=E2=80=A6
> - [Medium] This problem wasn't introduced by this patch, but bonding IPv6
>   neighbor solicitation probes over stacked VLANs still get the inner=E2=
=80=A6
>
> --
>
> vlan: require skb->data at mac_header in __vlan_insert_inner_tag()
>
> This commit makes __vlan_insert_inner_tag() return -EINVAL when mac_heade=
r is
> set but skb->data does not point at it. The aim is to prevent MAC header
> corruption and a 16-bit mac_header wrap that led to an out-of-bounds read=
 in
> the bridge receive path. Callers with an unset mac_header are unaffected.
>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>=EF=BC=88
>
> [Severity: Low]
> This isn't a code bug, but there's a stray full-width parenthesis after t=
he
> closing angle bracket in the Signed-off-by trailer. Could it be removed?
>
> > diff --git a/include/linux/if_vlan.h b/include/linux/if_vlan.h
> > index c0cfb87d66825..5433c151ca132 100644
> > --- a/include/linux/if_vlan.h
> > +++ b/include/linux/if_vlan.h
> > @@ -367,6 +367,10 @@ static inline int __vlan_insert_inner_tag(struct s=
k_buff *skb,
> >       const u8 meta_len =3D mac_len > ETH_TLEN ? skb_metadata_len(skb) =
: 0;
> >       struct vlan_ethhdr *veth;
> >
> > +     if (unlikely(skb_mac_header_was_set(skb) &&
> > +                  skb_mac_header(skb) !=3D skb->data))
> > +             return -EINVAL;
> > +
>
> [Severity: High]
> Does this check cause every well-formed frame on the reported bridge path=
 to
> be dropped, rather than tagged and bridged?
>
> The commit message points at the VLAN protocol-mismatch branch of
> __allowed_ingress(), but that caller is unchanged and still pushes a fixe=
d
> ETH_HLEN:
>
> net/bridge/br_vlan.c:__allowed_ingress() {
>     ...
>         skb_push(skb, ETH_HLEN);
>         skb =3D vlan_insert_tag_set_proto(skb, skb->vlan_proto,
>                                         skb_vlan_tag_get(skb));
>         if (unlikely(!skb))
>                 return false;
>
>         skb_pull(skb, ETH_HLEN);
>     ...
> }
>
> After a VLAN_FLAG_REORDER_HDR=3D0 receive and an act_mirred ingress redir=
ect,
> skb->data is 18 bytes past the MAC header. If the frame carries a hwaccel=
 tag
> whose protocol differs from br->vlan_proto, pushing 14 bytes leaves skb->=
data
> at skb_mac_header(skb) + 4.
>
> The new condition is then always true, regardless of headroom:
>
> __allowed_ingress()
>   vlan_insert_tag_set_proto()
>     vlan_insert_inner_tag()
>       __vlan_insert_inner_tag()    returns -EINVAL
>       dev_kfree_skb_any(skb)
>
> The out-of-bounds read and the header corruption in this branch are gone,=
 but
> the changelog only says "Return -EINVAL" and doesn't mention that this
> traffic is lost.
>
> Could __allowed_ingress() push the real MAC offset, insert at the real
> mac_len and pull back by the matching amount instead? vlan_do_receive()
> already does this:
>
> net/8021q/vlan_core.c:vlan_do_receive() {
>     ...
>         unsigned int offset =3D skb->data - skb_mac_header(skb);
>     ...
>         skb_push(skb, offset);
>         skb =3D *skbp =3D vlan_insert_inner_tag(skb, skb->vlan_proto,
>                                             skb->vlan_tci, skb->mac_len);
>         if (!skb)
>                 return false;
>         skb_pull(skb, offset + VLAN_HLEN);
>         skb_reset_mac_len(skb);
>     ...
> }
>
> [Severity: Low]
> Should the kernel-doc in include/linux/if_vlan.h be updated for this new
> precondition? The comments above both __vlan_insert_inner_tag() and its
> wrapper __vlan_insert_tag() still say:
>
>  * Does not change skb->protocol so this function can be used during rece=
ive.
>  *
>  * Returns: error if skb_cow_head fails.
>
> Neither comment says that skb->data must point at the MAC header when
> mac_header is set, or that -EINVAL is returned otherwise.
>
> On receive, skb->data is normally past the MAC header, so a caller follow=
ing
> the "can be used during receive" text without first pushing back to the M=
AC
> header would now get -EINVAL.
>
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but ca=
n
> bonding IPv6 neighbor solicitation probes over stacked VLANs still get th=
e
> inner tag written into the ICMPv6 message?
>
> In drivers/net/bonding/bond_main.c, bond_ns_send() inserts the VLAN tags
> before any IPv6 or Ethernet header exists:
>
> drivers/net/bonding/bond_main.c:bond_ns_send() {
>     ...
>         skb =3D ndisc_ns_create(slave_dev, daddr, saddr, 0);
>     ...
>         if (bond_handle_vlan(slave, tags, skb)) {
>                 slave_update_last_tx(slave);
>                 ndisc_send_skb(skb, &mcaddr, saddr);
>         }
> }
>
> At that point skb->data points at struct nd_msg. ndisc_alloc_skb() only s=
ets
> the transport header, so mac_header is unset and the new check is skipped=
.
>
> For a nonzero inner VLAN ID, bond_handle_vlan() then calls:
>
>         skb =3D vlan_insert_tag_set_proto(skb, tags->vlan_proto,
>                                         tags->vlan_id);
>
> This moves the first 12 bytes of struct nd_msg as if they were Ethernet
> addresses, and writes the TPID and TCI inside the target address.
>
> ndisc_send_skb() also still finds icmp6_hdr(skb) at the old start of the
> message, which is now skb->data + 4, so the checksum is stored at the wro=
ng
> offset too.
>
> Would these malformed probes go unanswered and lead bonding to mark the
> slaves down when ns_ip6_target is reached through two stacked VLAN device=
s?
>
> [Severity: High]
> This isn't a bug introduced by this patch, but can skbs with
> mac_len > ETH_HLEN still be forwarded by the bridge with a corrupted Ethe=
rnet
> header when __allowed_ingress() doesn't need to insert a tag?
>
> That is the case when VLAN filtering is off, when there is no hwaccel tag=
, or
> when the hwaccel tag protocol matches the bridge. __vlan_insert_inner_tag=
()
> is never called there, so the new check doesn't run.
>
> With VLAN_FLAG_REORDER_HDR=3D0, vlan_do_receive() leaves skb->data 18 byt=
es past
> the MAC header. If tc then redirects the skb to the ingress of a bridge p=
ort,
> tcf_mirred_to_dev() in net/sched/act_mirred.c finds skb->data at the netw=
ork
> header and makes no adjustment:
>
>         expects_nh =3D want_ingress || !m_mac_header_xmit;
>         at_nh =3D skb->data =3D=3D skb_network_header(skb);
>         if (at_nh !=3D expects_nh) {
>
> br_handle_frame_finish() in net/bridge/br_input.c uses eth_hdr(skb), the =
real
> header, for the locked-port check, FDB learning and destination lookup.
>
> On transmit, a fixed ETH_HLEN is pushed:
>
> net/bridge/br_forward.c:br_dev_queue_push_xmit() {
>         skb_push(skb, ETH_HLEN);
>         if (!is_skb_forwardable(skb->dev, skb))
>                 goto drop;
>     ...
> }
>
> Doesn't this start the transmitted frame 4 bytes into the original MAC
> header? With original destination D and source S, the wire addresses woul=
d be:
>
>   destination: D[4..5] S[0..3]
>   source:      S[4..5] TPID TCI
>
> These differ from the addresses used for the FDB, locked-port and ebtable=
s
> decisions. Once this topology is configured, any sender on the VLAN could
> trigger it and would control most of the emitted address bytes.
>
> The commit message says broader mac_len normalization across act_mirred a=
nd
> bridge ingress is left to separate changes. Is this path intended to be
> covered by those?
>
> >       if (unlikely(!pskb_may_pull(skb, mac_len)))
> >               return -EINVAL;
> >
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261226114037.492521-4-bestswngs%40gmail.com


Hi,

the [High] item: frames with mac_len > ETH_HLEN were already
corrupted here before (and bridge egress also assumes ETH_HLEN), while
normal

REORDER_HDR=3D1 QinQ frames have mac_len =3D=3D ETH_HLEN and are
unaffected.

Dropping misaligned skbs in __vlan_insert_inner_tag() is intentional.

I will fix the Signed-off-by typo, update the kernel-doc comments, and
note the drop in v2.

pw-bot: cr
