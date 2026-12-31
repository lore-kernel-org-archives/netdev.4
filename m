Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676798;
	b=Od7+aLtWEclEUV+yJRLHucGdkDDvwW/aaCE9xD02r/KQ4MUgiOPr/GkOzMHCBY2MvSeq
	 QyItYjUUcMz2Eg3M4xFTLvuyrrrNCh0Gdm36p3un5j4DSbMFNZEh4m4HWCFl5tCQjWtbx
	 iqLujoF1SIJGNMY8MijbsT4kW/kA7Lsz3qlw5fVJ7u2QE29V1wkoqecoINrxgK1OttJH4
	 qdEW3oW6O/h+q/dZQyW0JsZo1aXa/CSkuknHRRj+5lT849bsPi+ABK/QaM5PIChTGgcdw
	 b/VsMcn4i53Yf7BYnLIn0UJSUerHfFkW68IGeAgdtDBkOy0ncePbXLbaWuulIRa5Z1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676798;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7bCiqvKrguXXH71hQ81xSUKPRzYptO4iXi0TlzeGESQ=;
	b=eAGnfAxiz5Qhbz8wJNQaqQ7m/gYvFl0cHFIHhe/AU4NIXpSGcSBDpdOy3GQwiFz+sQ9b
	 1eM9qm5e/c7FTI6ICz43OV2+wB3boLDMGrPKiLmxQM1pfcfP66bci7Xx1Lt4kizbMSe+z
	 20hlXn6CCdomPSKTNzNXwYNGJQHEezTUex7vDfO4ezCP7dY4qS03ltR2PDMjO/9WY0FoF
	 FcU+UBG3mXdckTxgUO5dlReeBNBldkPATV2dSi5hu6C41wtJ9lYRmIkYwNHT+XA2pH6hs
	 FwoIu+/5K37dbLuOr9L5yzR80vwAF/IRDc03LBhv/64/RzxAqLuHxy7IJsq//tE7Uvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUyctzi1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA73606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUyctzi1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5981F000DA;
	Thu, 31 Dec 2026 00:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676798;
	bh=7bCiqvKrguXXH71hQ81xSUKPRzYptO4iXi0TlzeGESQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EUyctzi1srcNR5ImmvyWo4yzN9XZdho7bLfuTUk9K7ZIQ9F53CPBhqqtkPmH6fqbp
	 PiGROlSiqEjOkJ+o0ijyaylaTkg4O9Zma9ENPaE1+5Naj+sRU8OW4dTTan9+kh/pPX
	 Zl9nTWkFKZj0WioJ8QtQwwnDq09FB5HkfxtoCDqwk/B16apC3T5DKq8FfMkeIKroH2
	 MqjMKrvX/u7migad5BI/Oe/E6czYSLme6HhFRc6XSosq5Z12sXsUfIJh6wkAxsYoBz
	 08pW7TeNUx64jFIXiGzXtf0YcZkN3/916AJltnwRkwLe4LTS76YBUU/nkDrGC6zQ3C
	 9iBD/NFJKknSg==
Subject:
 Re: [PATCH net] atm: br2684: scope device name lookup to the socket netns
From: netdev-bot+sashiko@kernel.org
To: lee@jaeyeong.cc
Cc: netdev@vger.kernel.org, linux-atm-general@lists.sourceforge.net,
 3chas3@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Thu, 31 Dec 2026 00:26:37 +0000
Message-ID: <179867679740.2435140.9703491089879166955@kernel.org>
In-Reply-To: <20261227.bug109.0557ad9597c32ef4@jaeyeong.cc>
References: <20261227.bug109.0557ad9597c32ef4@jaeyeong.cc>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 (2) · High: 1 (2) · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new check in br2684_find_dev() does not fully close the
  misattachment the commit message describes.
- [Low] The commit message does not say that the br2684_setfilt() hunk
  fixes a separate kernel oops.
- [Low] The commit has no Signed-off-by: tag from the author, Jaeyeong
  Lee.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  br2684_setfilt() has a use-after-free write in the lookup block the…
- [Critical] This problem wasn't introduced by this patch, but the VCC
  teardown path in br2684_push() can free a net_device that another VCC…
- [High] This problem wasn't introduced by this patch, but
  br2684_regvcc() does not reject a VCC that already has a br2684…
- [High] This problem wasn't introduced by this patch, but
  br2684_regvcc() publishes a brvcc before initializing it.

--

atm: br2684: scope device name lookup to the socket netns

This commit passes the ATM socket's network namespace to br2684_find_dev() and
checks it when matching a br2684 device by name. The lookup by device number
is unchanged. It also checks for a failed lookup in br2684_setfilt() before
converting the net_device to its private data.

> Pass the ATM socket's namespace to br2684_find_dev() and check it when
> matching a name. PVC sockets are currently restricted to init_net.
> Keep the numeric lookup unchanged because br2684 device numbers are
> allocated globally. Check for a failed lookup before converting the
> device to its private data in the filter path.

[Severity: Low]
This isn't a bug in the code, but could the commit message say that the
br2684_setfilt() change also fixes an oops?

Before this patch, the lookup in net/atm/br2684.c:br2684_setfilt() was:

	brdev = BRPRIV(br2684_find_dev(&fs.ifspec));
	if (brdev == NULL || list_empty(&brdev->brvccs) ||

netdev_priv() returns the address of dev->priv, so BRPRIV(NULL) is a small
non-NULL pointer and the brdev == NULL test never fired.

A BR2684_SETFILT request with an ifname or devnum matching no br2684 device
then reached list_empty() on a near-NULL address with devs_lock held. No
namespaces are needed to trigger that.

The subject and Fixes: tag only describe the namespace issue, so a backporter
can't tell that this hunk is a separate crash fix.

> This issue was found with static analysis.
>
> Fixes: ce286d327341 ("[NET]: Implement network device movement between namespaces")

[Severity: Low]
The commit message ends at the Fixes: tag with no Signed-off-by: tag. Could
one be added in a resend?

The note about LLM assistance is only present below the --- separator, so it
would be dropped when the patch is applied. Should it move into the commit
message?

> diff --git a/net/atm/br2684.c b/net/atm/br2684.c
> index 05712c28386af..27c43f3007b44 100644
> --- a/net/atm/br2684.c
> +++ b/net/atm/br2684.c

[ ... ]

> @@ -136,7 +137,8 @@ static struct net_device *br2684_find_dev(const struct br2684_if_spec *s)
>  	case BR2684_FIND_BYIFNAME:
>  		list_for_each(lh, &br2684_devs) {
>  			net_dev = list_entry_brdev(lh);
> -			if (!strncmp(net_dev->name, s->spec.ifname, IFNAMSIZ))
> +			if (net_eq(dev_net(net_dev), net) &&
> +			    !strncmp(net_dev->name, s->spec.ifname, IFNAMSIZ))
>  				return net_dev;

[Severity: High]
Can this lookup still return the wrong device while a namespace move is in
progress?

br2684_find_dev() reads dev_net(net_dev) and net_dev->name under devs_lock,
but the writers of those fields don't take devs_lock. The ioctl path holds
ioctl_mutex and devs_lock, not RTNL.

__dev_change_net_namespace() runs under RTNL and switches the namespace before
it replaces a conflicting name:

net/core/dev.c:__dev_change_net_namespace() {
    ...
	dev_net_set(dev, net);
	netdev_unlock(dev);
	dev->ifindex = new_ifindex;
    ...
	if (new_name[0]) {
		/* Rename the netdev to prepared name */
		write_seqlock_bh(&netdev_rename_lock);
		strscpy(dev->name, new_name, IFNAMSIZ);
		write_sequnlock_bh(&netdev_rename_lock);
	}
    ...
}

Starting from the scenario in the commit message, suppose the old nas0 moves
back to init_net while the new nas0 exists there. This can happen through
default_device_exit_net() when the other namespace is destroyed:

CPU1
__dev_change_net_namespace(old nas0)
    dev_net_set(dev, &init_net);
    /* dev->name is still "nas0" */

CPU2
br2684_regvcc()
    write_lock_irq(&devs_lock);
    br2684_find_dev()
        /* old nas0 is first in br2684_devs and matches both checks */
    list_add(&brvcc->brvccs, &brdev->brvccs);

CPU1
    strscpy(dev->name, new_name, IFNAMSIZ);

The VCC is then left attached to the old device. The by-name lookup in
br2684_setfilt() has the same window and could set the filter on the wrong
device.

Would it work to take RTNL before devs_lock around the lookup and attach?
br2684_create() already calls register_netdev() under ioctl_mutex, so that
lock order exists today.

>  		}
>  		break;
> @@ -368,9 +370,12 @@ static int br2684_setfilt(struct atm_vcc *atmvcc, void __user * arg)
>  		 * This is really a per-vcc thing, but we can also search
>  		 * by device.
>  		 */
> +		struct net_device *net_dev;
>  		struct br2684_dev *brdev;
> +
>  		read_lock(&devs_lock);
> -		brdev = BRPRIV(br2684_find_dev(&fs.ifspec));
> +		net_dev = br2684_find_dev(sock_net(sk_atm(atmvcc)), &fs.ifspec);
> +		brdev = net_dev ? BRPRIV(net_dev) : NULL;
>  		if (brdev == NULL || list_empty(&brdev->brvccs) ||
>  		    brdev->brvccs.next != brdev->brvccs.prev)	/* >1 VCC */
>  			brvcc = NULL;

[Severity: Critical]
This isn't a bug introduced by this patch, but can br2684_setfilt() write to a
freed brvcc just after this lookup?

The brvcc found by device name or number can belong to a different ATM socket.
devs_lock is dropped before the filter is written, and no reference is held:

net/atm/br2684.c:br2684_setfilt() {
    ...
			brvcc = list_entry_brvcc(brdev->brvccs.next);
		read_unlock(&devs_lock);
		if (brvcc == NULL)
			return -ESRCH;
    ...
	memcpy(&brvcc->filter, &fs.filter, sizeof(brvcc->filter));
    ...
}

If the owning socket is closed between read_unlock() and memcpy(), the object
is unlinked and freed immediately:

vcc_release()
  vcc_destroy_socket()
    br2684_push(vcc, NULL)
      br2684_close_vcc()
        kfree(brvcc)

vcc_release() takes lock_sock() on the socket being closed but not
ioctl_mutex, so it isn't serialized against the ioctl. The memcpy() would then
put the user supplied prefix and netmask into freed slab memory.

Could the memcpy() be done before read_unlock(&devs_lock)?

> @@ -548,7 +553,7 @@ static int br2684_regvcc(struct atm_vcc *atmvcc, void __user * arg)
>  	 */
>  	atomic_set(&brvcc->qspace, 2);
>  	write_lock_irq(&devs_lock);
> -	net_dev = br2684_find_dev(&be.ifspec);
> +	net_dev = br2684_find_dev(sock_net(sk_atm(atmvcc)), &be.ifspec);

[Severity: Critical]
This is a pre-existing issue, but can br2684_regvcc() find a net_device here
that br2684_push() is about to free?

When a VCC is destroyed, br2684_push() tests brdev->brvccs without devs_lock
and doesn't repeat the test once it has the lock:

net/atm/br2684.c:br2684_push() {
    ...
		br2684_close_vcc(brvcc);
		if (list_empty(&brdev->brvccs)) {
			write_lock_irq(&devs_lock);
			list_del(&brdev->br2684_devs);
			write_unlock_irq(&devs_lock);
			unregister_netdev(net_dev);
			free_netdev(net_dev);
		}
    ...
}

With one task closing the last VCC on nas0 and another issuing
ATM_SETBACKEND for nas0 on a different socket:

CPU1
br2684_push(vcc, NULL)
    br2684_close_vcc(brvcc);
    list_empty(&brdev->brvccs) is true

CPU2
br2684_regvcc()
    write_lock_irq(&devs_lock);
    br2684_find_dev() returns nas0
    list_add(&brvcc->brvccs, &brdev->brvccs);
    write_unlock_irq(&devs_lock);

CPU1
    list_del(&brdev->br2684_devs);
    unregister_netdev(net_dev);
    free_netdev(net_dev);

The new VCC keeps brvcc->device and its brvccs linkage pointing into the freed
net_device. Later calls to br2684_push(), br2684_pop() and br2684_close_vcc()
on that VCC would then access freed memory.

Should the list_empty() test and the list_del() be done together under
devs_lock?

>  	if (net_dev == NULL) {
>  		pr_err("tried to attach to non-existent device\n");
>  		err = -ENXIO;

[Severity: High]
This is a pre-existing issue, but should br2684_regvcc() reject a VCC that
already has a br2684 backend?

The checks after this lookup cover a NULL push callback and a device that
already has a VCC. A second ATM_SETBACKEND on the same connected socket,
naming a different and unattached br2684 device, passes both of them and
reaches:

net/atm/br2684.c:br2684_regvcc() {
    ...
	atmvcc->user_back = brvcc;
	brvcc->encaps = (enum br2684_encaps)be.encaps;
	brvcc->old_push = atmvcc->push;
	brvcc->old_pop = atmvcc->pop;
	brvcc->old_release_cb = atmvcc->release_cb;
    ...
}

At that point atmvcc->push, pop and release_cb are already the br2684
callbacks, so they are saved as their own old callbacks.

On the next TX completion, br2684_pop() calls brvcc->old_pop(vcc, skb), which
is br2684_pop() again with the same brvcc, and this recurses without end.

If the socket is closed instead:

br2684_push(vcc, NULL)
  br2684_close_vcc(brvcc)
    brvcc->atmvcc->user_back = NULL
    brvcc->old_push(brvcc->atmvcc, NULL)
      br2684_push(vcc, NULL)
        net_dev = brvcc->device    <-- brvcc is NULL

The first brvcc also stays linked on the first device and still points at the
atm_vcc.

[Severity: High]
This isn't a bug introduced by this patch, but does br2684_regvcc() publish
the new brvcc before it is initialized?

Later in the function, the zeroed object is added to the list and devs_lock is
dropped before the fields are set:

net/atm/br2684.c:br2684_regvcc() {
    ...
	list_add(&brvcc->brvccs, &brdev->brvccs);
	write_unlock_irq(&devs_lock);
	brvcc->device = net_dev;
	brvcc->atmvcc = atmvcc;
    ...
}

If the interface is already up and transmits in that window,
br2684_start_xmit() can pick this brvcc under read_lock(&devs_lock) while
brvcc->atmvcc is still NULL:

	atmvcc = brvcc->atmvcc;

	bh_lock_sock(sk_atm(atmvcc));

Reading /proc/net/atm/br2684 in the same window has a similar problem, since
br2684_seq_show() dereferences brvcc->atmvcc->dev->number without a NULL
check.

Could the brvcc fields be filled in before the list_add()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227.bug109.0557ad9597c32ef4%40jaeyeong.cc
