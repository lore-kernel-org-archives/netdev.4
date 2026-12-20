Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763003;
	b=KmYa1t2gUhCJHlc6fazbi5AKvrlifH8h06TTEwtDxTR8DW6ojZge9Zya2ukz8HKz5gcA
	 8995XSl2lavYF+q+PiVI1tieiuff+X7ZuVxisK4kucd5KnnVsdQYFqLLXTzSkhO3h1uHc
	 MOftntou8ef5hUBaFSWzA5Cuogt9qFJhdXQtiCWoLAoc9nfy97CL4b9EV7QJ0lowS8fCf
	 +ULhJ50CbTfHd56Szm077KMUZtgztibs3XDWGOFAjSrQnpxqRpXfrBFBUGDiWI3X0ltWB
	 b/bYVJHb/ouRN5u524XfpwOfM73B4FJXH7cNdaRUu5f6zSqZz915nMkUUIymlJw45WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763003;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4swMnlVeUnUR58hkf9gpAnFjiBznXg+hguN5ssVOYJk=;
	b=BCIDkXoij7Znq1DoQgCQSmPCEfx1FG2pAsilax9iD8WWVgw3jI1aI3E/E9yITToGsIAY
	 ACCmu8d3rlIQSC5aTxsMdG3NNuT46avM20ZkMzl2kBy+tILzKX6NdtdOSmhjOYz9Ag+B1
	 YXQVWPPHrFHQbPZzzyYvR6+hl8KSeb1ICL2a8HLwzPshHhpW4YD83z1A1ckxMs22B5TfF
	 ni2UujdeB3tjg0g8A7qyu6L5qan9Lx4tJAvzDDkdEnr0LV56SHgzC+kVGrKZ9qx5dAt3H
	 CDwx4h134ghXKybHP/pJhts1qJ33hNC8yjka3AUxlRAXoTZ6YUZQLjSdSzLtaB8ySpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otm9jjuf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2672E606A334
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 10:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otm9jjuf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938711F000D9;
	Sun, 20 Dec 2026 10:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763002;
	bh=4swMnlVeUnUR58hkf9gpAnFjiBznXg+hguN5ssVOYJk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=otm9jjufVmeI83kXjQhImvmUgfDPk3Jxr9QHF8/WKUmUcDJQcyGFyirocdpJnoU9F
	 podnN3MQy5YRunjAnvF+u13sTJNeNkHu2EEcRr4vQ4LeRagS+qZnm8gTcuVsmpxCP8
	 sNl9bYqJJVMdJZjTrhEEaUHr+1te2sWA/Z2evygUkzrzmKnGt1LCDLRT4Q1w74h4MH
	 il3fMu4YffmSsTE1SdWJAuaHTNO8DjwDWIoh+QMhUzGQIOdH7mf4WZaMEypQQ0wNoE
	 lJMdq64shmGlA8HYIGkul72dU8H3v5cpqFJxBmrFAz5O9LzxfvP/DR72YCajuSCkco
	 B+rx56MBeHh6A==
Subject: Re: [PATCH net 2/2] seg6: enforce seg6_require_hmac on decapsulation
 without SRH
From: netdev-bot+sashiko@kernel.org
To: 1578597627@qq.com
Cc: netdev@vger.kernel.org, andrea.mayer@uniroma2.it, dsahern@kernel.org,
 idosch@nvidia.com, kuba@kernel.org
Date: Sun, 20 Dec 2026 10:36:42 +0000
Message-ID: <179776300218.3147.6851846904471241960@kernel.org>
In-Reply-To: <tencent_3346098C6B72260CE197344EB1FF7224700A@qq.com>
References: <tencent_3346098C6B72260CE197344EB1FF7224700A@qq.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves open the one flavor path that actually accepts
  SRH-less packets: NEXT-C-SID on End and End.X.
- [Medium] The new no-SRH HMAC check in end_flv8986_core()
  (net/ipv6/seg6_local.c, lines 876-885) never changes behaviour, and…
- [Medium] The patch changes the user-visible meaning of the
  seg6_require_hmac sysctl without saying so and without updating…
- [Low] seg6: duplicate NULL-SRH check outside seg6_hmac_validate_skb()

--

seg6: enforce seg6_require_hmac on decapsulation without SRH

This commit makes decap_and_validate() and end_flv8986_core() drop
packets that carry no SRH when the ingress interface has
seg6_require_hmac > 0, or when the inet6_dev cannot be found. The aim is
to stop SRH-less packets from bypassing the HMAC requirement at
End.DT4/End.DT6/End.DT46 and in the RFC 8986 End flavors path.

> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index b76e98effd74c..53471ace81565 100644
> --- a/net/ipv6/seg6_local.c
> +++ b/net/ipv6/seg6_local.c
> @@ -262,8 +262,14 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
>  		return false;
>  
>  #ifdef CONFIG_IPV6_SEG6_HMAC
> -	if (srh && !seg6_hmac_validate_skb(skb, srh))
> +	if (!srh) {
> +		struct inet6_dev *idev = __in6_dev_get(skb->dev);
> +
> +		if (!idev || READ_ONCE(idev->cnf.seg6_require_hmac) > 0)
> +			return false;

[Severity: Low]
Both new blocks open-code the policy that seg6_hmac_validate_skb()
already implements:

- look up the inet6_dev with __in6_dev_get()
- fail closed if it is NULL
- READ_ONCE() idev->cnf.seg6_require_hmac and compare it against zero

Before this patch, seg6_hmac_validate_skb() was the only place that read
seg6_require_hmac. After it, there are three copies of that logic that
have to be kept in sync.

Could seg6_hmac_validate_skb() handle a NULL srh directly instead? The
only place it uses srh before applying the policy is:

	tlv = seg6_get_tlv_hmac(srh);

Suppose that became:

	tlv = srh ? seg6_get_tlv_hmac(srh) : NULL;

With tlv == NULL, every remaining path returns before srh is touched:

- require_hmac > 0 returns false
- require_hmac < 0 returns true
- require_hmac == 0 returns true

The !idev case already returns false.

That matches the behavior of the open-coded blocks. Both call sites, in
decap_and_validate() and end_flv8986_core(), could then go back to a
plain:

	if (!seg6_hmac_validate_skb(skb, srh))

As far as I can see, the existing callers (ipv6_srh_rcv() and
get_and_validate_srh()) always pass a non-NULL srh. They would not be
affected.

The end_flv8986_core() hunk may turn out to be unnecessary, as asked
above. That would leave only the decap_and_validate() call site.
Keeping the policy in seg6_hmac.c still seems cleaner, though. Would
you consider moving the NULL handling there for the next version?

[Severity: Medium]
Does this change what seg6_require_hmac means to users?

Documentation/networking/seg6-sysctl.rst describes it in terms of SR
packets:

seg6_require_hmac - INTEGER
	Define HMAC policy for ingress SR-enabled packets on this interface.
	...
	* 1 - Drop SR packets without HMAC, validate SR packets with HMAC

The seg6_enabled entry just above it says the relevant packets are "those
with SRH present and DA = local". Before this patch the code matched that,
because seg6_hmac_validate_skb() only ran when an SRH was present.

With this branch, every packet without an SRH is dropped when
seg6_require_hmac > 0. It is also dropped, whatever the sysctl value, when
__in6_dev_get() returns NULL. The documentation is not updated to match.

decap_and_validate() is also called by input_action_end_dx2(),
input_action_end_dx4() and input_action_end_dx6(), not just by the DT
behaviors. The commit message only names End.DT4/DT6/DT46. Should
End.DX2/DX4/DX6 be listed too?

Decap behaviors are expected to receive SRH-less packets. Two examples are
single-SID reduced encapsulation from any headend, and Linux encap.red
without HMAC, where seg6_do_srh_encap_red() sets
skip_srh = !sr_has_hmac(osrh).

On interfaces with seg6_require_hmac=1, wouldn't all of that traffic now
be silently dropped at every DT/DX SID?

The patch has a Fixes: tag, so it will likely reach stable. Should the
semantics change be mentioned in the changelog and in the sysctl
documentation?

> +	} else if (!seg6_hmac_validate_skb(skb, srh)) {
>  		return false;
> +	}
>  #endif

[ ... ]

> @@ -868,8 +874,14 @@ static int end_flv8986_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
>  	srhoff = srh ? ((unsigned char *)srh - skb->data) : 0;
>  	pinfo = seg6_get_srh_pktinfo(srh);
>  #ifdef CONFIG_IPV6_SEG6_HMAC
> -	if (srh && !seg6_hmac_validate_skb(skb, srh))
> +	if (!srh) {
> +		struct inet6_dev *idev = __in6_dev_get(skb->dev);
> +
> +		if (!idev || READ_ONCE(idev->cnf.seg6_require_hmac) > 0)
> +			goto drop;

[Severity: Medium]
Can an SRH-less packet get through end_flv8986_core() even without this
check? The commit message says:

  The same applies to the RFC 8986 End flavors path.

When srh is NULL, seg6_get_srh_pktinfo() returns
SEG6_LOCAL_PKTINFO_NOHDR. end_flv8986_core() is only reached when fops is
non-zero and NEXT-C-SID is not set. SEG6_LOCAL_FLV8986_SUPP_OPS contains
only PSP, so flvmask can only be PSP.

The action table has no NOHDR entries:

static const u8 flv8986_act_tbl[FLV8986_ACT_TBL_SIZE] = {
	/* PSP variant for packet where SRH with SL = 1 */
	tbl_cfg(PSP, SL_ONE, F_PSP),
	/* End for packet where the SRH with SL > 1*/
	tbl_cfg(END, SL_MORE, F_PSP),
};

So seg6_local_flv8986_act_lookup() returns SEG6_LOCAL_FLV_ACT_UNSPEC, and
the switch already drops the packet:

	case SEG6_LOCAL_FLV_ACT_UNSPEC:
		fallthrough;
	default:
		...
		goto drop;

That drop uses the same reason (SKB_DROP_REASON_NOT_SPECIFIED) and the
same -EINVAL as the new early drop. End/PSP also never decapsulates.

If that's right, this hunk only moves an existing drop earlier and does
not change behavior. Should it be dropped, and the commit message fixed,
so stable backporters don't think a second bypass was closed here?

> +	} else if (!seg6_hmac_validate_skb(skb, srh)) {
>  		goto drop;
> +	}
>  #endif

[Severity: High]
Does the NEXT-C-SID flavor still allow the bypass that the commit message
describes for the End flavors path?

input_action_end() and input_action_end_x() check for NEXT-C-SID before
end_flv8986_core() is ever reached. So the new check above never runs for
those SIDs:

input_action_end() {
	...
	if (seg6_next_csid_enabled(fops))
		return end_next_csid_core(skb, slwt);
	...
	return end_flv8986_core(skb, slwt);
}

When the argument is non-zero, end_next_csid_core() forwards the packet
without looking at the SRH at all:

end_next_csid_core() {
	...
	if (seg6_next_csid_is_arg_zero(daddr, finfo))
		return input_action_end_core(skb, slwt);

	/* update DA */
	reason = seg6_next_csid_advance_arg(skb, finfo);
	...
	return input_action_end_finish(skb, slwt);
}

end_x_next_csid_core() does the same thing through
input_action_end_x_finish(). Neither path calls seg6_get_srh(),
get_and_validate_srh() or seg6_hmac_validate_skb(), and neither reads
seg6_require_hmac. seg6local runs as the dst input, so ipv6_srh_rcv() is
not reached either.

Say seg6_require_hmac=1 on the ingress interface. A remote sender could
send a packet to a NEXT-C-SID End or End.X locator with a non-zero
argument and either no SRH or an SRH without an HMAC TLV. That packet
would still get End/End.X processing and be forwarded:

seg6_local_input()
  input_action_end() / input_action_end_x()
    end_next_csid_core() / end_x_next_csid_core()
      seg6_next_csid_advance_arg()
      input_action_end_finish() / input_action_end_x_finish()

A later local DT/DX SID would still hit the new check in
decap_and_validate(). Even so, isn't this the "omit the SRH" bypass that
the commit message says is now closed for the End flavors path?

Should the check go into end_next_csid_core() and end_x_next_csid_core()
instead of end_flv8986_core()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_542041B32001187FB9B1859D84C39E934E05%40qq.com
